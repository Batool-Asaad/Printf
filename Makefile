NAME = libftprintf.a

CC = cc
CFLAGS = -Wall -Wextra -Werror
CFILES = ft_dispatcher.c ft_print_char.c ft_print_hexa_lower.c \
ft_print_nbr.c ft_print_unsigned_d.c ft_print_address.c \
ft_printf.c ft_print_hexa_upper.c ft_print_string.c 

OFILES=$(CFILES:.c=.o)

all: $(NAME)

$(NAME): $(OFILES)
	ar rcs $(NAME) $(OFILES)

%.o: %.c ft_printf.h
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OFILES)

fclean: clean
	rm -f $(NAME)

re: fclean all
.PHONY: all clean fclean re

