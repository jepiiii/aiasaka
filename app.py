import os
import asyncio
import discord
from discord.ext import commands
from dotenv import load_dotenv

load_dotenv()

TOKEN = os.getenv("DISCORD_TOKEN")
VOICE_CH = os.getenv("VOICE_CHANNEL")

if not TOKEN:
    raise ValueError("DISCORD_TOKEN is missing. Add it to your .env file.")

intents = discord.Intents.default()
intents.message_content = True
intents.voice_states = True

bot = commands.Bot(command_prefix="!", intents=intents)

FILE_PATH = "/app/fixed.mp3"


@bot.event
async def on_ready():
    print(f"Bot is ready as {bot.user}")

    channel = bot.get_channel(VOICE_CH)

    if channel is None:
        try:
            channel = await bot.fetch_channel(VOICE_CH)
        except Exception as e:
            print(f"Invalid voice channel ID or cannot access channel: {e}")
            return

    if not isinstance(channel, discord.VoiceChannel):
        print("The provided CHANNEL_ID is not a voice channel.")
        return

    if bot.voice_clients:
        voice_client = bot.voice_clients[0]
    else:
        voice_client = await channel.connect()

    while True:
        if not voice_client.is_playing():
            audio = discord.FFmpegPCMAudio(FILE_PATH)
            voice_client.play(audio)

        await asyncio.sleep(1)


bot.run(TOKEN)
