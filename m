Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695169;
	b=INeitgecWmnWJ3ZEhnPeajpcb/lgYiT99jbxpkX5qGvCHa0H8fu1pA2AbpmW86HSBa5g
	 yzobMwmxcrhnuSwsr4SpAe5oSY4dSflrLS26zNS8v81Cy+PrrREY/BGEj0lHcv1NeqUWG
	 JQsOTdx4AB+pXcm1AU39ylkhaBKpzlCN5d45XRGFLHWtaarbxhSq/EmfGluQeJTzhdE43
	 XlWJrsA7XdiFeD8n5pjXpPJRZELNkTahEvlcqBiwbmRSqHDYJcf6YkMn6TqsdVDsvJKp8
	 B3BT6mtCWMf3ACEqcB1jK+YNOZqP5vz4OoVAIUxJYZ/EbeRtL6ds1InQX53psAA6bQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vsztzm5QM1Ig8Ens4a20oDInA8Q8XQJGpDAFn7e5e4k=;
	b=MnIqkAJqVF1T3wDsz1yQP7cxBT2XSxpSfotaV4GOoQI+UdQW4V6MBBB6Iz6gLFnhkACG
	 AqkpzkW21aIo8rf+wgAZCATbYnudefvUhz0+JTSwZIuiA+/T5CtkZxKZMhmguxjAgU5An
	 owDrJCFEdkG6WzsDfanlEuMvyS95jgl7QpRYzppIc4fad8MzBfsFJfq1G1PNc5GiohwfA
	 Xj6y3bwRFHlWJW9/de8tXrEE9hZRMm9KWi7HzdiZJCzjrOCWZabOD5J+AL1y+3tfTCHbt
	 vFmT51WrPENvAsq3X+gS5tlc6sBAqrCC/kTIRLg14Jk3ItIHz7GSroBrPJBfzTAne8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvxdsC53;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F59C606A686;
	Tue,  8 Dec 2026 01:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvxdsC53
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014411F0092B;
	Tue,  8 Dec 2026 01:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695169;
	bh=vsztzm5QM1Ig8Ens4a20oDInA8Q8XQJGpDAFn7e5e4k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CvxdsC538Sf1yWLW7I5shLt+V2EpyaiC4El4nRr5vnNHe4mKv2cBTmjpj7YdZeDEZ
	 eVT6JOAHvOx545hFIkady3u1IRHRL6Y4wpIejqAx6R6VUFJglS4qJdMCKW0d7EoHWr
	 eKigwofTu4cY8tnvB5d4guuus8aNUY0Fx2u5iWHPJlTV4TE+c+4pefaSy/3w5GBvvd
	 7trkM4xNVQhv3z92BsxvvrsqKWr22opZXOBZkoqAKaHfhFyk8M/txpnZtThmlKd8vk
	 3Tiz7q9uQAhf9aFZNSKHssP7SY9TTuORiS3mCrqrKVfe0KAbb5d0mIRKpuUdA/6VBM
	 3XUwNF/wUAKZQ==
Message-ID: <sashiko-outbox-255582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207205900.4033348-12-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-12-alexei.starovoitov@gmail.com>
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
Date: Tue, 08 Dec 2026 01:59:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf_nic: mlx5: mlx5_alloc_channels() ignores max_num_eqs_24b
  and can underflow
--

commit d584d8c6bb406888b2de281db515cac0e0eae23a
Author: Alexei Starovoitov <ast@kernel.org>

net: bpf_nic: mlx5: Add the queues

This commit adds the mlx5 bpf_nic data path, including EQ, CQ, RQ, and SQ
allocation in probe(), hardware queue creation in open(), and the xmit,
tx_flush, poll, and irq_enable callbacks.

> diff --git a/drivers/net/bpf_nic/progs/mlx5.bpf.c b/drivers/net/bpf_nic/p=
rogs/mlx5.bpf.c
> index c1d02b29f31f8..704adb6085386 100644
> --- a/drivers/net/bpf_nic/progs/mlx5.bpf.c
> +++ b/drivers/net/bpf_nic/progs/mlx5.bpf.c
> @@ -931,6 +931,733 @@ static int mlx5_function_teardown(struct bpf_nic *n=
ic)

[ ... ]

> +/* The heap frees nothing, so probe() allocates rings, and open() reuses=
 them */
> +static int mlx5_alloc_channels(struct bpf_nic *nic, u32 nr)
> +{
> +	u32 eqs =3D MLX5_CAP_GEN(mdev, max_num_eqs) ?:
> +		  BIT(MLX5_CAP_GEN(mdev, log_max_eq));
> +	int err;
> +
> +	nr =3D min(nr, eqs - MLX5_NUM_ASYNC_EQS);
> +	nr =3D min(nr, BIT(MLX5_CAP_GEN(mdev, log_max_rq)));
> +	nr =3D min(nr, BIT(MLX5_CAP_GEN(mdev, log_max_sq)));
> +	mdev->num_channels =3D nr;
> +
> +	for (u32 i =3D 0; i < nr; i++) {
> +		err =3D mlx5_alloc_channel(nic, &mdev->channels[i]);
> +		if (err)
> +			return err;
> +	}
> +	return 0;
> +}

[Severity: Medium]
Should mlx5_alloc_channels() check cmd_hca_cap_2.max_num_eqs_24b when
computing eqs, and guard against eqs < MLX5_NUM_ASYNC_EQS?

On an SR-IOV VF, mlx5_devlink_port_fn_max_io_eqs_set() restricts VF EQs
via max_num_eqs_24b, and max_num_eqs does not always reflect that limit
(see 29c6a562bf53 ("net/mlx5: Use max_num_eqs_24b capability if set") and
mlx5_max_eq_cap_get()).

Without checking max_num_eqs_24b, mdev->num_channels can exceed the
firmware EQ limit.  mlx5_open_channels() then fails mlx5_create_eq(),
leaving the interface stuck in a restart loop.

Also, if firmware reports eqs < MLX5_NUM_ASYNC_EQS (such as eqs =3D=3D 1),
the unsigned subtraction eqs - MLX5_NUM_ASYNC_EQS underflows and leaves
mdev->num_channels unclamped at hw->max_queues instead of failing probe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207205900.4033=
348-1-alexei.starovoitov@gmail.com?part=3D11
