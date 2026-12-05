#!/bin/sh

VERSION="v1.1.0"
LOCALES=("zhs" "zht" "merged")
PREDICT_PATH="$PWD/predict"

mkdir -p $PREDICT_PATH

echo "Version : ${VERSION}"
for locale in ${LOCALES[@]}; do
    filename="predict-$locale.db"
    echo "Filename: ${filename}"

    output_path="$PREDICT_PATH/$filename"
    if [ -e "$output_path" ]; then
        echo "  [!] File exists"
        continue
    fi

    curl -sL https://github.com/kenspc/rime-predict-zh/releases/download/$VERSION/$filename -o $output_path -w "  [-] Status code: %{http_code}\n"
done
