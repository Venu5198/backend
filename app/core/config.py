from pydantic import BaseModel
import os


class Settings(BaseModel):
    app_name: str
    environment: str
    service_port: int


def get_settings() -> Settings:
    try:
        return Settings(
            app_name=os.environ["APP_NAME"],
            environment=os.environ["ENVIRONMENT"],
            service_port=int(os.environ["SERVICE_PORT"]),
        )
    except KeyError as e:
        raise RuntimeError(f"Missing required environment variable: {e}")
