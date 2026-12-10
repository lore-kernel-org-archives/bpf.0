Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893826;
	b=4AJ9eztwHZx4jOLmbt9XXq7xagdWgwYV6FJF4HYeEHGqM0aARdoLIl3kjqI7xmZivF9M
	 pHUGqt/ARnuzrB+IXi+6+gSfwAuZSazAjM305QgVv7D+INESGZuS0CUoBCjMIFd7jeemR
	 M2TfE4M2OYGdRw4R2CKhFlx8HTe5/dSnMHPW+yhtQLa4UvRxFC18uBf1ekd+ULGwlvq8h
	 5Boegb6Merad3vnmhotMrAct4MFAFNCeNfyGzNHI1BSIumk3FuQ/EK7RUIN5oI5p5qdEa
	 vHj0Z4Nqak1/8v8Mgtjmg0YmOOanbSdrD1qZHKRpcbhEg6tGc9gf+PBFVBfE84/L72w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WjjnkOpzBycbO82m3fv+Umh1rVktaqkWH4Ywk8BA6Uk=;
	b=VRX5Z9flqYD9GI44h0ymb/YbM2mhOX+Vx43mJEZfl5pGUjz1pdo44t+10oUjmbUIzL1U
	 KIsLpWPPElcq11Dckat4xRNfNWVdl+m7dOhhEWH4JjAGhlOPXkiVeI11IBZx4YQeKT18a
	 CeAfdiE05PdCMcYH1+YFLAZ2OsfC6zgOnRGdVp/Dq8KN/wQqdw7BJgWbBJuGBgehDKMeI
	 jtbWqZtvj/EtdvIVE0rvsXfM0YT2ko3eLLJoh85VKzOGPXs7lE9upFD6xB6rneqfovzFY
	 ya1GTWfId/jCOEWNXNiE3GvGUnPcU5W8Z1czZlIkCZMoE93vYPA8jgiFN9a6AhXKPKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8Kn3JsV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA1C606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 09:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8Kn3JsV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B0771F0092B;
	Thu, 10 Dec 2026 09:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893826;
	bh=WjjnkOpzBycbO82m3fv+Umh1rVktaqkWH4Ywk8BA6Uk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P8Kn3JsVMG+ZOQi9wVoXGkeqILxIAN4JgCKFDeoy+ldo/rONoOggjS0GUgTVf9uU6
	 bNxkuVavtMCOAWDY3/fkNZokwH1eqg5W8m4MpWvJsCMdtr6pj15mN5g4ZgNip6kszW
	 0Vs2ghe027kgQY7TUeGYoMXSTAUrjVU+NpO3G81dtoD3cb/wa5a0qz9T83GXZ7/C45
	 B0+55Gd8mjbtGOUTt9SgXxgsXb7bpVp/jm2veWlZaIe6GGipZ4MumPJ5WmD12eCPu4
	 B3+cYRXKbFJi7v2rAGTXqHespMcnzNhuf3ST1wrJRUsIh1S+vgF7uPhglOCveVi9ms
	 75Ue2jcF/iqOw==
Message-ID: <sashiko-outbox-260626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/8] xsk: group control path only members of
 xsk_buff_pool together
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason Xing" <kerneljasonxing@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261209090933.58563-3-kerneljasonxing@gmail.com>
References: <20261209090933.58563-1-kerneljasonxing@gmail.com>
 <20261209090933.58563-3-kerneljasonxing@gmail.com>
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
Date: Thu, 10 Dec 2026 09:10:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] xsk: commit message misattributes xskb_list updates to
  xp_alloc()/xp_free()
--

commit 9d3c65cea5e9bde7d22d53f2e1df491de3819440
Author: Jason Xing <kerneljasonxing@gmail.com>

xsk: group control path only members of xsk_buff_pool together

This commit moves dma_pages_cnt into the control-path section of struct
xsk_buff_pool and moves six data-path members out of it into the
data-path section.

> 5-6. free_list && xskb_list: both updated per buffer by
> xp_alloc()/xp_free()

[Severity: Low]
Is the commit message accurate about how xskb_list is updated?

xp_alloc() and xp_free() only touch pool->free_list.  pool->xskb_list is
instead used on the multi-buffer zero-copy RX path (for example in
xsk_buff_add_frag(), xsk_buff_free() for fragmented buffers, and
xsk_rcv_zc()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209090933.5856=
3-1-kerneljasonxing@gmail.com?part=3D2
