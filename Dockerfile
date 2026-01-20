# 1. Mərhələ: Build mərhələsi (Kodu kompilyasiya etmək üçün)
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Solution və proyekt fayllarını kopyalayırıq
COPY ["HelloWorld.sln", "./"]
COPY ["HelloWorld/HelloWorld.csproj", "HelloWorld/"]
COPY ["HelloWorld.Tests/HelloWorld.Tests.csproj", "HelloWorld.Tests/"]

# Kitabxanaları bərpa edirik (Restore)
RUN dotnet restore

# Bütün kodu kopyalayıb publish edirik
COPY . .
RUN dotnet publish "HelloWorld/HelloWorld.csproj" -c Release -o /app/publish

# 2. Mərhələ: Runtime mərhələsi (Yüngül və sürətli işləmək üçün)
FROM mcr.microsoft.com/dotnet/runtime:8.0
WORKDIR /app
COPY --from=build /app/publish .

# Proqramı işə salan komanda
ENTRYPOINT ["dotnet", "HelloWorld.dll"]