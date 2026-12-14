Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258928;
	b=F1MfE+wt2PGQby3oFo2NklBWlqbMQMqJTazu26+yGmVoZiMMr7rBWPgvD7HiJOAV7AZc
	 DQeX4M5/mGfi2x2kwhA5q1W5GhAnLiUdTz0c14NOZSzOMSCNzErGTC0VNi4Q8ZJi1yA6+
	 kBHf2WzBZNWf231XI3Odr97/QKGSXvIES4rkG2v5F5smR2gi1/dYPHAvsL32UOYOZBPYb
	 s/okDizEyOX/MQOpGlnSC4SHXlY5jwhbRMiuA6o0kpsmZ/jQohjOZ6WoE28eyKUUykMbs
	 2mfuCQFjPEPeGrEdx8AnJLjKgMIS7UFljDQPuDJwKnR1M4ONBx2YjFBZlvIKCRds0bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K8ybhu/gn4r2CQ1JLiYdK316Eukp77J5e/Ff3U7gjiI=;
	b=1W9xE5pHAy+orZCOua8ZcVjGd570MJl644H9Ry5YrAo4VNZjuS8tZUrK9TMACjFijOys
	 eELdwUryw4MEbhSJoB0Wy9ECNa5dHDY0rxF6bRtt3qifpEfwbyjIqoDwSp2vajPmCXSC6
	 aDu0tWajxJhqRETs/J1ZOf6fiwNRur0s36buojicw2IAJkk6oCilKjZk8NF2ZGjk/51V5
	 1ks05eKR6iMou584BJ6t59es+wyuY/svkwIAhSsY/8bvbTfOMN7JHMhiP3xuJfVgz16T3
	 PTlaRp+3NVliygu8HmaRp+OgHoVhT3n1f1fdIXs+2fLcrEH+VEargpDltoxSWHnsfew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SplpytzH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24E9606A32D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SplpytzH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F1341F01563;
	Mon, 14 Dec 2026 14:35:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258928;
	bh=K8ybhu/gn4r2CQ1JLiYdK316Eukp77J5e/Ff3U7gjiI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SplpytzHs7snDw83YtS0boAswUw4KOUtWZBEIacFBajLp8cVV3zuF9dPzn4PHkVDe
	 UFYAEHELjPl4eOfy7SoDpeUYaZwDCk+nyRof9pNyZhWLw6xFTrsYo22aLke041c97k
	 7LxVM046kMWJlisnIYVHpSHt9SLAPIFBFF7dfD2WeLn2irqy9H12nfy/IxB+Npjq8h
	 8JHZmM5fl082JgPL2DzYKs9ry2dy8h+rbUZV/vD7jArba347Kasn2PsM32of3Pbsv4
	 z/xKIpA60QDqXaNlN6rnIcuKkhwQ/mPDwdIb9mx/Rj4aFB+8+g07l8sqH/IJKDnyb/
	 1hHrLiJxjVLwA==
Message-ID: <sashiko-outbox-268710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 04/16] tcp: move protocol agnostic TCP
 functions out of tcp_ipv4.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fernando Fernandez Mancera" <fmancera@suse.de>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261213142444.4623-5-fmancera@suse.de>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-5-fmancera@suse.de>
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
Date: Mon, 14 Dec 2026 14:35:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tcp: duplicate include of linux/skbuff_ref.h in net/ipv4/tcp.c
--

commit b432be41f12c5efa95b1fd2c0a83bde8ae828386
Author: Fernando Fernandez Mancera <fmancera@suse.de>

tcp: move protocol agnostic TCP functions out of tcp_ipv4.c

This commit moves protocol-agnostic TCP code from net/ipv4/tcp_ipv4.c
to net/ipv4/tcp.c, renames tcp_v4_destroy_sock() to tcp_destroy_sock(),
and guards IPv4-only paths in TCP and procfs with CONFIG_IPV4.

> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 5f1bee0d5f87a..b32f906903904 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -268,6 +268,8 @@
>  #include <linux/errqueue.h>
>  #include <linux/static_key.h>
>  #include <linux/btf.h>
> +#include <linux/proc_fs.h>
> +#include <linux/skbuff_ref.h>

[Severity: Low]
linux/skbuff_ref.h is already included earlier in net/ipv4/tcp.c right
after linux/skbuff.h, so this second include is redundant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213142444.4623=
-1-fmancera@suse.de?part=3D4
