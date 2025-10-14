#!/bin/bash

# 获取当前用户名
CURRENT_USER=$(whoami)

# 获取当前用户的完整信息 (GECOS字段)
USER_INFO=$(getent passwd $CURRENT_USER | cut -d: -f5)

# 获取当前用户的主目录
USER_HOME=$(getent passwd $CURRENT_USER | cut -d: -f6)

# 获取当前用户的默认shell
USER_SHELL=$(getent passwd $CURRENT_USER | cut -d: -f7)

# 生成一个随机文件名
RANDOM_FILENAME="user_info_$(openssl rand -hex 4).sh"

# 将信息写入随机命名的文件
cat << EOF > "$RANDOM_FILENAME"
# Generated on $(date)
Username: $CURRENT_USER
Full Name: $USER_INFO
Home Directory: $USER_HOME
Shell: $USER_SHELL
EOF

echo "Current user information has been saved to $RANDOM_FILENAME"