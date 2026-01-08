#!/bin/bash

SCAN_PATH="$1"

time=$(date +"%d.%m.%Y %H:%M:%S")

echo "Starting Tool at: $time"

echo -e "\e[32mNextcloud Cloud-Sync Tool by @KaenguruuDev\e[0m"
echo ""

for dir in "$SCAN_PATH"/*/; do
        [ -d "$dir" ] || continue
        name=$(basename "$dir")

        echo -e "\e[36mProcessing: $name\e[0m"

        if [ -f "$dir/SYNC" ]; then
                sync_content=$(<"$dir/SYNC")

                echo -e "\e[35mCompressing $name to $sync_content.tar.gz\e[0m"
                tar -zcf "$sync_content.tar.gz" -C "$SCAN_PATH" "$name"

                echo -e "\e[35mUploading $sync_content.tar.gz to https://cloud.create-n-beyond.de\e[0m"
                rclone copy $sync_content.tar.gz nextcloud:Backups/

                echo -e "\e[35mSynced $sync_content.tar.gz to cloud. Removing temporary file: $sync_content.tar.gz\e[0m"
                rm $sync_content.tar.gz
        else
                echo -e "\e[33mSkipping $name because it does not contain a SYNC file.\e[0m"
        fi

        echo -e "\e[36mFinished processing $name\e[0m"
        echo ""

done

echo -e "\e[32mAll directories were synced to the remote.\e[0m"
