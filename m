Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696426;
	b=PvoaL5qzD0yzz7dtjs9UGtJdUNIciGXFALCqF2qHgOjQB5bYjsZRQ/jZSZmwL+DpA62n
	 DClauoL3ZPiNvW/Kb7na+JMGBVRngWWAmqRwUWNW099rcoW0awNdUA4rY7Wvw3neWPT6j
	 zFkf/DvKf5Wte9XOULJdhoWJ21uXMcw4s7JhhXNHaPvl2hrShGYSRdSyzFHeMh0bUC1I4
	 m+4EPngvu104GiEKXGBQ6kaAeLXydyddDpJqiJtolRWr/GYu1sRs9Uv5Dps9LpotkoUKP
	 3Qz8iDe/W3GZwbQ/d2giBFB5waUYzzLY21ScbGUWH+4iYFbU5BNvhRYGFwqEQYHR5cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ludLdOa6Q7fRDDTujzsCAHHwE01rB1SOyvjkn7JGGyc=;
	b=N3bE+pYQwsMecrXNTz/t8xmk/r1FkluquMU6UzVH7tvZh4AaM4JqeKtCYYLSn9wXaxng
	 gJHwvREyrLhM3W8a5lpZZLFvp137Pk7NsBj0dZQbhraHr40xYzWzlB+afWNA+d7lFd0t1
	 Y2HvbrkfgdHiuPykwlA8CVKMAdhtoHX5ZXBQiVNtlSoVhfV42o3KCNrJn6dZ2lfJcnrrZ
	 ZKrFyKTTsLaRvEqmVZygg2fLDLYTYGUgRK9bt5K9/OEKQ9I/JvbyEOH0mLPVTaoG07v5q
	 nwYcOvKwU2dn8uAHgXIWUo5jUHpcVKEvaqMYDIUz9q8uSgxVgJXZd32hBVAECoJMALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJ+Bht1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AC0606A31D;
	Tue,  8 Dec 2026 02:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJ+Bht1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE5E1F0092B;
	Tue,  8 Dec 2026 02:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696426;
	bh=ludLdOa6Q7fRDDTujzsCAHHwE01rB1SOyvjkn7JGGyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WJ+Bht1hYDRPkU1rGDZHP60w+TVPWBRP7MIjPU5Gre0wb10dX1pgFFauKjBuKKLQy
	 xw2kH4Ez8PH7tqhrForamzllkZlu5jx6mXYfsguXLuRx+D7lbbzcABKRbHVSdJ0hdi
	 GbWUPmRz6+gbp3TN3u3vlug3gbeTwtUzad1CZ+h+GaIVHLluJvYiIeqC+jZ7/uuMul
	 bZX+Sb+MxvG+jAHeiTG5wMhv3OEq4pWiR+K1Hf+stEqPB5kzSgKe6mUQZoGuqnlTAi
	 LdLOVZej0CIHnMwwg2xuPOD5EqeGzOiYtvrzX2lTeSq5GOkIfVa35mysHF8XcKSu/C
	 dFwFU1X71iprA==
Message-ID: <sashiko-outbox-255603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 12/12] net: bpf_nic: mlx5: Add steering, RSS
 and the port
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207205900.4033348-13-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-13-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 02:20:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: bpf_nic: mlx5: mlx5_disable_local_lb() requires both UC
  and MC caps
- [Medium] net: bpf_nic: mlx5: adding table_id to mlx5_obj splits
  mlx5_sq TX cacheline
- [Low] net: bpf_nic: mlx5: mlx5_query_speed() misses data_rate_oper
  fallback
--

commit dddbca1234ecfe7fedc259f179617af049078e53
Author: Alexei Starovoitov <ast@kernel.org>

net: bpf_nic: mlx5: Add steering, RSS and the port

This commit completes the mlx5 BPF NIC driver by adding RSS, L2 and TTC flow
steering, MTU and link/speed configuration, async event handling, and a
selftest loader entry.

> diff --git a/drivers/net/bpf_nic/progs/mlx5.bpf.c b/drivers/net/bpf_nic/p=
rogs/mlx5.bpf.c
> index 704adb6085386..069bd55b15b3d 100644
> --- a/drivers/net/bpf_nic/progs/mlx5.bpf.c
> +++ b/drivers/net/bpf_nic/progs/mlx5.bpf.c

[ ... ]

> @@ -1658,6 +1697,648 @@ static void mlx5_update_missed(struct bpf_nic *ni=
c)

[ ... ]

> +/* Do not receive the frames that this function sends */
> +static int mlx5_disable_local_lb(struct bpf_nic *nic)
> +{
> +	void __arena *in, *ctx;
> +
> +	if (!MLX5_CAP_GEN(mdev, disable_local_lb_mc) ||
> +	    !MLX5_CAP_GEN(mdev, disable_local_lb_uc))
> +		return 0;
> +
> +	in =3D mlx5_modify_vport_init();
> +	MLX5_SET(modify_nic_vport_context_in, in,
> +		 field_select.disable_mc_local_lb, 1);
> +	MLX5_SET(modify_nic_vport_context_in, in,
> +		 field_select.disable_uc_local_lb, 1);
> +	ctx =3D MLX5_ADDR_OF(modify_nic_vport_context_in, in, nic_vport_context=
);
> +	MLX5_SET(nic_vport_context, ctx, disable_mc_local_lb, 1);
> +	MLX5_SET(nic_vport_context, ctx, disable_uc_local_lb, 1);
> +	return mlx5_cmd_exec(nic);
> +}

[Severity: Medium]
Does mlx5_disable_local_lb() skip disabling local loopback when firmware
advertises only one of disable_local_lb_mc or disable_local_lb_uc?

Those two capabilities are independent (see mlx5_nic_vport_update_local_lb()
in drivers/net/ethernet/mellanox/mlx5/core/vport.c).  With || here, a device
that only supports disabling unicast local loopback returns early and leaves
it enabled, allowing the function to receive frames it transmitted itself.

Returning early only when both capabilities are absent and gating each
field_select bit on its own capability would handle partial support.

[ ... ]

> +static u32 mlx5_query_speed(struct bpf_nic *nic)
> +{
> +	void __arena *reg;
> +	u32 modes;
> +
> +	reg =3D mlx5_reg_init(MLX5_REG_PTYS, MLX5_ST_SZ_BYTES(ptys_reg), false);
> +	MLX5_SET(ptys_reg, reg, local_port, 1);
> +	MLX5_SET(ptys_reg, reg, proto_mask, MLX5_PTYS_EN);
> +	if (mlx5_reg_exec(nic))
> +		return 0;
> +
> +	modes =3D MLX5_GET(ptys_reg, mlx5_reg_out(), ext_eth_proto_oper);
> +	if (!modes)
> +		return 100 * MLX5_GET(ptys_reg, mlx5_reg_out(), data_rate_oper);
> +
> +	for (u32 i =3D 0; i < ARRAY_SIZE(mlx5_link_speeds); i++) {
> +		if (modes & BIT(i))
> +			return mlx5_link_speeds[i];
> +	}
> +	return 0;
> +}

[Severity: Low]
Can mlx5_query_speed() miss the data_rate_oper fallback when
ext_eth_proto_oper reports an unmapped link mode?

mlx5_link_speeds[] has zero-valued holes (bits 2, 18, 21, and 22) and does
not cover bits 24 through 31, so a matching bit returns 0 instead of falling
back to 100 * data_rate_oper, leaving bpf_nic_set_link() with speed 0.

Checking mlx5_link_speeds[i] !=3D 0 in the loop and falling back to
100 * data_rate_oper after the loop would cover both zero and unmapped mode=
s.

[ ... ]

> diff --git a/drivers/net/bpf_nic/progs/mlx5.h b/drivers/net/bpf_nic/progs=
/mlx5.h
> index 92d8f3291b4d7..54840c648a707 100644
> --- a/drivers/net/bpf_nic/progs/mlx5.h
> +++ b/drivers/net/bpf_nic/progs/mlx5.h

[ ... ]

> @@ -327,12 +334,86 @@ struct mlx5_db {

[ ... ]

>  /* Something that a command has created in the card */
>  struct mlx5_obj {
>  	struct mlx5_obj __arena *prev;
>  	u32 id;
> +	u32 table_id;		/* of a flow group */
>  	u16 destroy_opcode;
>  	bool exists;
>  };

[Severity: Medium]
Does adding table_id to struct mlx5_obj split the hot TX cacheline of
struct mlx5_sq?

struct mlx5_obj grows from 16 to 24 bytes, which pushes sq->pc and
sq->frames_sent past byte 64 onto cacheline 1 alongside frames_at[0..13].
Every mlx5_xmit() then dirties two cachelines instead of one and false-shar=
es
cacheline 1 with NAPI reads of c->sq.frames_at[index] in mlx5_poll_tx_cq().

Because struct mlx5_obj is also embedded in eq, rx_cq, tx_cq, and rq, the
poll-side eq + rx_cq + tx_cq layout in struct mlx5_channel expands from two
cachelines to three.

Only the six flow groups in mdev->groups[] use table_id in
mlx5_destroy_obj(); deriving it from the group index or storing it outside
struct mlx5_obj would keep struct mlx5_obj at 16 bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207205900.4033=
348-1-alexei.starovoitov@gmail.com?part=3D12
