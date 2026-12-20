#include <SFML/Graphics.hpp>

int main()
{
    const int WINDOW_WIDTH = 800;
    const int WINDOW_HEIGHT = 600;

    sf::RenderWindow window(sf::VideoMode({WINDOW_WIDTH, WINDOW_HEIGHT}),
                            "Wrapped Moving Rectangle");
    window.setFramerateLimit(60);

    sf::RectangleShape rectangle(sf::Vector2f(100.f, 50.f));
    rectangle.setPosition({350.f, 275.f});
    rectangle.setFillColor(sf::Color::Green);

    float speed = 5.0f;

    while (window.isOpen())
    {
        while (auto event = window.pollEvent())
        {
            if (event->is<sf::Event::Closed>())
                window.close();
        }

        if (sf::Keyboard::isKeyPressed(sf::Keyboard::Key::Up))
            rectangle.move({0.f, -speed});
        if (sf::Keyboard::isKeyPressed(sf::Keyboard::Key::Down))
            rectangle.move({0.f, speed});
        if (sf::Keyboard::isKeyPressed(sf::Keyboard::Key::Left))
            rectangle.move({-speed, 0.f});
        if (sf::Keyboard::isKeyPressed(sf::Keyboard::Key::Right))
            rectangle.move({speed, 0.f});

        sf::Vector2f pos = rectangle.getPosition();
        sf::Vector2f size = rectangle.getSize();

        if (pos.x + size.x <= 0)
            rectangle.setPosition({WINDOW_WIDTH, pos.y});
        else if (pos.x >= WINDOW_WIDTH)
            rectangle.setPosition({-size.x, pos.y});

        if (pos.y + size.y <= 0)
            rectangle.setPosition({pos.x, WINDOW_HEIGHT});
        else if (pos.y >= WINDOW_HEIGHT)
            rectangle.setPosition({pos.x, -size.y});

        window.clear();
        window.draw(rectangle);
        window.display();
    }

    return 0;
}