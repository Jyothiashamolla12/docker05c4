# Use OpenJDK 11 slim as the base image
FROM eclipse-temurin:11-jdk

# Set the working directory inside the container
WORKDIR /APP

# Copy all files from the current directory on the host into the container's /APP folder
COPY . .

# Compile the Java file
# Make sure the filename matches the public class name exactly (case-sensitive)
RUN javac Samplename.java

# Set the default command to run the compiled Java class
CMD ["java", "Samplename"]
