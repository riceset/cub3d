/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   update_graphics.c                                  :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: riceset <tkomeno@student.42tokyo.jp>       +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2024/07/02 17:15:54 by riceset           #+#    #+#             */
/*   Updated: 2024/07/02 17:15:59 by riceset          ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "cub3d.h"

void	update_graphics(t_data *data)
{
	render_wall(data, &data->img);
	draw_minimap(data, data->img);
	if (mlx_put_image_to_window(data->img.mlx, data->img.mlx_win,
			data->img.img, 0, 0) != SUCCESS)
	{
		fprintf(stderr, "Unable to display frame.\n");
		mlx_loop_end(data->img.mlx);
	}
}
