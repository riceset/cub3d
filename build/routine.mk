all: $(NAME)

$(NAME): $(OBJS) $(MLX_DIR)/libmlx.a $(LIBFT_DIR)/libft.a
	@ $(CC) $(CFLAGS) -o $@ $(OBJS) -L$(MLX_DIR) -lmlx -framework AppKit -framework CoreGraphics -framework ImageIO -L$(LIBFT_DIR) -lft
	@ printf "$(CHECK) $(BLUE)Compiled $(NAME)!%-50.50s\n$(RESET)"

$(MLX_DIR)/libmlx.a: $(MLX_DIR)/mlx.m $(MLX_DIR)/mlx.h $(MLX_DIR)/Makefile
	@ $(MAKE) -C $(MLX_DIR)

$(LIBFT_DIR)/libft.a: $(wildcard $(LIBFT_DIR)/*.c $(LIBFT_DIR)/*.h) $(LIBFT_DIR)/Makefile
	@ $(MAKE) -C $(LIBFT_DIR)

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@ mkdir -p $(dir $@)
	@ $(CC) $(CFLAGS) $(INC) -o $@ -c $<
	$(call progress)

$(OBJ_DIR)/%.o: $(GNL_DIR)/%.c
	@ mkdir -p $(dir $@)
	@ $(CC) $(CFLAGS) $(INC) -c $< -o $@
	@ echo "$(GENERATE) $(YELLOW)Compiling GNL: $< $(RESET)"

$(OBJ_DIR)/%.o: $(FT_PRINTF_DIR)/%.c
	@ mkdir -p $(dir $@)
	@ $(CC) $(CFLAGS) $(INC) -c $< -o $@
	@ echo "$(GENERATE) $(YELLOW)Compiling ft_printf: $< $(RESET)"

clean:
	@ $(MAKE) -C $(MLX_DIR) clean
	@ $(MAKE) -C $(LIBFT_DIR) clean
	@ $(RM) $(OBJ_DIR)
	@ echo "$(REMOVE) $(BLUE)Removing $(NAME) object files $(RESET)"

fclean:
	@ $(MAKE) -C $(MLX_DIR) fclean
	@ $(MAKE) -C $(LIBFT_DIR) fclean
	@ $(RM) $(OBJ_DIR) $(NAME)
	@ echo "$(REMOVE) $(BLUE)Removing $(NAME) object files and $(NAME) $(RESET)"

re: fclean
	@ $(MAKE) all

-include $(OBJS:.o=.d)

.PHONY: all clean fclean re