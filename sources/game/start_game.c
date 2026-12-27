/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   start_game.c                                       :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: hhagiwar <hhagiwar@tokyo.42.school>        +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2024/06/30 17:32:44 by hhagiwar          #+#    #+#             */
/*   Updated: 2024/07/04 20:00:43 by riceset          ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "cub3d.h"

static int	on_key(int keycode, void *param)
{
	return (key_press(keycode, param));
}

static int	cleanup_graphics(t_mlx *img, int status)
{
	mlx_destroy_image(img->mlx, img->img);
	mlx_destroy_window(img->mlx, img->mlx_win);
	mlx_destroy_display(img->mlx);
	if (status != SUCCESS)
		fprintf(stderr, "Unable to initialize or display graphics.\n");
	return (status);
}

int	start_game(t_data *data)
{
	int	status;

	data->img.mlx = mlx_init();
	if (!data->img.mlx)
		return (ERROR);
	data->img.mlx_win = mlx_new_window(data->img.mlx, WIDTH, HEIGHT, "Cub3D");
	data->img.img = mlx_new_image(data->img.mlx, WIDTH, HEIGHT);
	if (!data->img.mlx_win || !data->img.img)
		return (cleanup_graphics(&data->img, ERROR));
	data->img.addr = mlx_get_data_addr(data->img.img, &data->img.bits_per_pixel,
			&data->img.line_length, &data->img.endian);
	render_wall(data, &data->img);
	draw_minimap(data, data->img);
	status = mlx_put_image_to_window(data->img.mlx, data->img.mlx_win,
			data->img.img, 0, 0);
	if (status == SUCCESS)
	{
		mlx_key_hook(data->img.mlx_win, on_key, data);
		mlx_close_hook(data->img.mlx_win, close_window, data);
		status = mlx_loop(data->img.mlx);
	}
	return (cleanup_graphics(&data->img, status));
}
