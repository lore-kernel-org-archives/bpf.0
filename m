Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529499;
	b=ybHZH3RV6VyLYzQEqoNSqTrNYSOO7fG/kItC/8xEStKl51qlTAcQDjdeGQ8fyaW3y+Gj
	 EP0yg4mB7Vc0tLXq0OnAUJb0uPALu7FIS1f4mdGOjOyU8Fsa/hQwjonqONXkaJ+nKPUQ2
	 3Scyrzn8gCu+sjaBuR4NqoPDZqhXFSVXneKlOYQUdKw9lU6pIrYbcnUqxHIlH4fDaQO+R
	 KwVT7MKETWmVDC22B2FJVsm3EBaKjZw9QOQAsdtcOgGP8R9e/rTL710y/eggdhtpfHZ3j
	 /PTl8gR3uyUmeWkvRrlZMHEXvN5Nf2ESLrCPLw0PzR8L9kowEA4y4v57M2M2pDyoa/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529499;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YSKijYJ428VxD9/huh2TK2I/Dqb+Bl0dO7pbGJQyABY=;
	b=FgBY71x1T8tC2pMxDxLg5lYxA4gmLBmjdArPxR3GKBzYvG480HqnqgS7NnbFfsa9NKMU
	 3BwVmfJoqoTHcaDq+SQKrn1p8R9CRykIMx/Me8//pbft6aax+rD/lG8/4FRhiERayEXKp
	 /+Te/rXn9aYTxe2CTGU4uF70OqVk3kxIAcjVtkJjR5G+H2mdbaSZB0tYxRWI6OVpKv42Y
	 8wa5az4i7szII+9V/57bTzSnCZORUsT6LKuDV8YnPiVHP3TkFlE37KC8opZsbKWj6TN0Q
	 aiLqqqYGAZ6BS2/ykX5XiGGrKJpObZRmiN99XOWB9LNj/upTE5inNQctDsj07NkO7ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaHqz1Mh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FBA606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 07:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaHqz1Mh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF2351F000D9;
	Tue, 29 Dec 2026 07:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798529498;
	bh=YSKijYJ428VxD9/huh2TK2I/Dqb+Bl0dO7pbGJQyABY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oaHqz1Mh/f0Xlbd8X+rmaVKZvghYWhSGnaRVVN0+0/xsy1fNYZgjuDV2siaMtPfPs
	 xvnUuRB0M+v9PLoKEps2wMCGCFgZJaLBPHsx8fnc9ug4o4eIVCLp8Wn1S2P0DX4Pca
	 jL1e8TVxZvEm4ODQ3OtlPPwKl23CZZabvpKcB3QhKcKgw0ZVnFYBOBhYcvoAgaq7YQ
	 APdoia5tIENnRPIGNv5nFz4zl8NfUBoRmAjQ11nwj0gCpOJLtAB5Wwx11bIam9bj0K
	 L14C01vCd0aYRIjZGVOn0GhRnDnM+bR8nA0lncGZRJ58DuMgMF4wpwPEpDxFVLbxGe
	 RLGxbbvbgPp3g==
Message-ID: <sashiko-outbox-291252@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 3/3] selftests/bpf: test End.DT6 decapsulation in
 End.BPF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Keon-Hyeong" <leegun25@proton.me>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261228163024.2263747-3-leegun25@proton.me>
References: <20261228163024.2263747-0-leegun25@proton.me>
 <20261228163024.2263747-3-leegun25@proton.me>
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
Date: Tue, 29 Dec 2026 07:31:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/bpf: linux/seg6.h included before libc headers
  breaks musl builds
- [Low] selftests/bpf: non-conforming multi-line comment style in
  run_lwt_seg6local()
--

commit 78d22a69c3b940df045cd60d05ba529fc8af05e2
Author: Lee Keon-Hyeong <leegun25@proton.me>

selftests/bpf: test End.DT6 decapsulation in End.BPF

This commit adds two local-delivery End.DT6 subtests (end_dt6_local and
end_dt6_ip6cb) to the lwt_seg6local BPF selftest alongside the existing
forwarding test.

> diff --git a/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c b/too=
ls/testing/selftests/bpf/prog_tests/lwt_seg6local.c
> index 1b25d5c5f8fb8..47b9f73b2d7eb 100644
> --- a/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c
> +++ b/tools/testing/selftests/bpf/prog_tests/lwt_seg6local.c

[ ... ]

> +#include <linux/seg6.h>
> +
>  #include "network_helpers.h"
>  #include "test_progs.h"

[Severity: Medium]
Does including <linux/seg6.h> before "network_helpers.h" and "test_progs.h"
break builds against musl libc?

<linux/seg6.h> pulls in <linux/in6.h> and <linux/libc-compat.h> before
<arpa/inet.h> and <netinet/in.h> are included by the selftest headers.  On
musl libc, this causes <linux/in6.h> to define struct in6_addr, struct
sockaddr_in6, and struct ipv6_mreq before <netinet/in.h> defines them
unconditionally, failing the build with struct redefinition errors.

Moving #include <linux/seg6.h> after "network_helpers.h" and "test_progs.h"
avoids the conflict.

[ ... ]

> +	if (test =3D=3D DT6_IP6CB) {
> +		/* The raw socket may also receive the IPv6 header
> +		 * if the transport header has not been fixed.
> +		 */

[Severity: Low]
BPF code uses the modern kernel multi-line comment style with the opening
/* on its own line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228163024.2263=
747-0-leegun25@proton.me?part=3D3
