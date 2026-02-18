.PHONY: local minikube build test clean logs

# Локальный запуск
local:
	docker-compose up -d

# Остановка локального сервиса
down:
	docker-compose down

# Сборка Go бинарника
build:
	go build -o bin/service main.go

# Тесты
test:
	go test -v ./...

# Просмотр логов
logs:
	docker-compose logs -f go-service

# Очистка
clean:
	rm -rf bin/ service.exe
	go clean