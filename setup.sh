read -p "Which TTS models would you like to download? jarvis/alan/both: " tts
read -p "Enter API Key (or "skip"): "  api_key
read -p "Which STT models would you like to download? small/large/both: " stt

if [ "$api_key" != "skip" ]; then    
    echo "api_key=$api_key" >> ~/jarvis/.env
fi

if [ "$tts" == "jarvis" ]; then 
    wget -O ~/jarvis/voices/jarvis-high.onnx "https://huggingface.co/jgkawell/jarvis/resolve/main/en/en_GB/jarvis/high/jarvis-high.onnx"
    wget -O ~/jarvis/voices/jarvis-high.onnx.json "https://huggingface.co/jgkawell/jarvis/resolve/main/en/en_GB/jarvis/high/jarvis-high.onnx.json"
elif [ "$tts" == "alan" ]; then
    wget -O ~/jarvis/voices/alan-high.onnx "https://huggingface.co/rhasspy/piper-voices/resolve/main/en/en_GB/alan/medium/en_GB-alan-medium.onnx"
    wget -O ~/jarvis/voices/alan-high.onnx.json "https://huggingface.co/rhasspy/piper-voices/resolve/main/en/en_GB/alan/medium/en_GB-alan-medium.onnx.json"
elif [ "$tts" == "both" ]; then
    wget -O ~/jarvis/voices/alan-high.onnx "https://huggingface.co/rhasspy/piper-voices/resolve/main/en/en_GB/alan/medium/en_GB-alan-medium.onnx"
    wget -O ~/jarvis/voices/alan-high.onnx.json "https://huggingface.co/rhasspy/piper-voices/resolve/main/en/en_GB/alan/medium/en_GB-alan-medium.onnx.json"
    wget -O ~/jarvis/voices/jarvis-high.onnx "https://huggingface.co/jgkawell/jarvis/resolve/main/en/en_GB/jarvis/high/jarvis-high.onnx"
    wget -O ~/jarvis/voices/jarvis-high.onnx.json "https://huggingface.co/jgkawell/jarvis/resolve/main/en/en_GB/jarvis/high/jarvis-high.onnx.json"
fi

if [ "$stt" == "small" ]; then 
    curl -X POST http://localhost:8000/v1/models/Systran%2Ffaster-whisper-small
elif [ "$stt" == "large" ]; then 
    curl -X POST http://localhost:8000/v1/models/Systran%2Ffaster-whisper-large
elif [ "$stt" == "both" ]; then 
    curl -X POST http://localhost:8000/v1/models/Systran%2Ffaster-whisper-small
    curl -X POST http://localhost:8000/v1/models/Systran%2Ffaster-whisper-large
fi