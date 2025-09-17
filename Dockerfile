# Step 1: Use Node.js v20 base image
FROM node:20-alpine

# Step 2: Set working directory inside container
WORKDIR /app

# Step 3: Copy package.json and package-lock.json first (for caching)
COPY package*.json ./

# Step 4: Install dependencies
RUN npm install

# Step 5: Copy all Strapi project files into container
COPY . .

# Step 6: Build Strapi (for production use)
RUN npm run build

# Step 7: Expose port
EXPOSE 1337

# Step 8: Start Strapi server (dev mode for now)
CMD ["npm", "run", "develop"]
