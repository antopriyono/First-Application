# Gunakan Node.js LTS sebagai base image
FROM node:20-alpine

# Buat folder kerja
WORKDIR /app

# Copy file package.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy semua file
COPY . .

# Expose port 3000
EXPOSE 3000

# Jalankan aplikasi
CMD ["node", "index.js"]

