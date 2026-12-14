Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258929;
	b=acKn6SCxyYKxqV2KUfmtD+VN0+Vy8Yxaq0lHKZa0lcc4c1z/OUsYAPl/c/Wze6KyDVw7
	 KYwhsLA+q83fvTPgVr2qs0lAytQUb0bDYbM4BaIDgU2aHW+29L06MXUjClNRwGT+KTHgD
	 Brg5iIXqzs4DXYu3RmgyOtXAbBYtF308yHhq5hAVQnx9reyW4/TGyfCptLDYV8zZCvU63
	 5EMA0EER/UCTxOPxArCW7DvqDD3HP6swNcTBe4dLFm0XO0dSnyWeVYzNffaABsedZUn2I
	 27KJQ/vGbe2Lsj408D2iJ6fn9ydzFSYQ85/2XFaFbvZIq8mjkCmI4Qwen7JuFBRaMWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258929;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6lRWThkDx8BQeaMo9yCpAs8Sf+17gxk7qtTE59ZchTA=;
	b=O2zHpRFMynNxQO6UToUFHFKWmL4qeMayM9CmDSKXrFoklBINqFQNmoORr5DWvPLpabem
	 RfdvJnVAaZV+AFvKdsgQNm8LjHPMPmJiHimBnLnidFi+7415qwfSGhppyO3FjslnB45Ve
	 AXR/lrv7v8O8l2ua1PDavGI3I94GairYpcpAnLFkCdUThlEsTooTk1V+EZtB6iqbKc3Oi
	 RmaiH65AEelKSyxUgOq+UZNANYqqpnrWWXh/wvWfWBH9T6vyUtx3rHRhqr+oDqgZnNKGr
	 UWizVUuKF5eALpTGDaaVtMCtNSocvd0Ih0dE1MYtBg+/AWoSmGno+tfNkt7YITdm3Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n38C4g7B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D553606A339
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n38C4g7B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 658211F00936;
	Mon, 14 Dec 2026 14:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258929;
	bh=6lRWThkDx8BQeaMo9yCpAs8Sf+17gxk7qtTE59ZchTA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n38C4g7Bd5WMb5I0TEmt0p0rqb6vZracmN84AKYWVv33qX0/XOz36Q2TNihsgDVpw
	 Qtq0Z5Ro7plTnm1y2b7QjxTZcN3clB8fQvJrg56u+dzgLuHlGkLy5q2Qe0YfPjaksy
	 O7VN4SgDN07OA9iHqjyCXVbBQgiZvAzNErDKMi2tzKp2NxYazwp0FP5BchbzFxU7lS
	 D1vaZ+PBxe/JY6Wp4ikxcDAwKuexkIzr3gLP9Zo94L7Mgd0GjNPitvmmMAQ/H6N8jl
	 VUJ0ZNbV71gX4CuXl4+4nm5EQ5cy2mZlYFvZ5y0xP9mIOTvWBZia4N6gS6+Z4qH6JY
	 CQ05eyDrQbcjA==
Message-ID: <sashiko-outbox-268715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 09/16] ipv4: fib: split common nexthop logic
 to fib_core.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fernando Fernandez Mancera" <fmancera@suse.de>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261213142444.4623-10-fmancera@suse.de>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-10-fmancera@suse.de>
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
Date: Mon, 14 Dec 2026 14:35:29 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] ipv4: nexthop: nh_create_ipv4() relies on inlining to drop
  unstubbed calls
- [Low] net: core: fib_core.o built unconditionally via obj-y when
  CONFIG_INET=3Dn
- [Low] net: fib_core.c narrows SPDX license from GPL-2.0-or-later to
  GPL-2.0-only
- [Low] net: fib_core.c missing direct linux/export.h include for
  EXPORT_SYMBOL_GPL
--

commit a054702380a3e00cfeb01732c878148d322acf2b
Author: Fernando Fernandez Mancera <fmancera@suse.de>

ipv4: fib: split common nexthop logic to fib_core.c

This commit moves shared FIB and nexthop helpers from net/ipv4/fib_frontend=
.c
and net/ipv4/fib_semantics.c into a new net/core/fib_core.c file, and adds
CONFIG_IPV4=3Dn stubs and guards so INET can be built without IPv4.

> diff --git a/include/net/ip_fib.h b/include/net/ip_fib.h
> index d0b4f261585a0..d1d7204f40799 100644
> --- a/include/net/ip_fib.h
> +++ b/include/net/ip_fib.h

[ ... ]

> @@ -579,10 +584,26 @@ void fib_select_multipath(struct fib_result *res, i=
nt hash,
>  void fib_select_path(struct net *net, struct fib_result *res,
>  		     struct flowi4 *fl4, const struct sk_buff *skb);
> =20
> +#if IS_ENABLED(CONFIG_IPV4)
>  int fib_nh_init(struct net *net, struct fib_nh *fib_nh,
>  		struct fib_config *cfg, int nh_weight,
>  		struct netlink_ext_ack *extack);
>  void fib_nh_release(struct net *net, struct fib_nh *fib_nh);
> +#else
> +static inline int fib_nh_init(struct net *net, struct fib_nh *fib_nh,
> +			      struct fib_config *cfg, int nh_weight,
> +			      struct netlink_ext_ack *extack)
> +{
> +	return -EAFNOSUPPORT;
> +}
> +
> +static inline void fib_nh_release(struct net *net, struct fib_nh *fib_nh)
> +{
> +}
> +#endif

[Severity: Low]
Can nh_create_ipv4() fail to link with CONFIG_INET=3Dy and CONFIG_IPV4=3Dn =
if the
compiler does not inline fib_nh_init()?

net/ipv4/nexthop.c is built under CONFIG_INET=3Dy, and nh_create_ipv4() cal=
ls
fib_check_nh() and fib_info_update_nhc_saddr() without CONFIG_IPV4=3Dn stubs
or an IS_ENABLED(CONFIG_IPV4) guard.  Because inline does not force inlinin=
g,
linking relies on the compiler inlining fib_nh_init() to drop those calls.

Also, unlike the sibling fib6_nh_init() stub in include/net/ip6_fib.h, this
stub returns -EAFNOSUPPORT without setting an extack message via
NL_SET_ERR_MSG().

[ ... ]

> diff --git a/net/core/Makefile b/net/core/Makefile
> index c20e520358b8e..315e437a49d8c 100644
> --- a/net/core/Makefile
> +++ b/net/core/Makefile
> @@ -12,7 +12,7 @@ obj-$(CONFIG_SYSCTL) +=3D sysctl_net_core.o
>  obj-y		     +=3D dev.o dev_api.o dev_addr_lists.o dst.o netevent.o \
>  			neighbour.o rtnetlink.o utils.o link_watch.o filter.o \
>  			sock_diag.o dev_ioctl.o tso.o sock_reuseport.o \
> -			fib_notifier.o xdp.o flow_offload.o gro.o \
> +			fib_notifier.o fib_core.o xdp.o flow_offload.o gro.o \
>  			netdev-genl.o netdev-genl-gen.o netdev_work.o gso.o

[Severity: Low]
Should fib_core.o be gated on CONFIG_INET instead of being added to obj-y?

All callers of the symbols in net/core/fib_core.c require CONFIG_INET=3Dy
(including mpls_valid_fib_dump_req(), which guards its call with
IS_ENABLED(CONFIG_INET)), so obj-y links dead code and an unused
ip_valid_fib_dump_req export into CONFIG_INET=3Dn kernels.

> diff --git a/net/core/fib_core.c b/net/core/fib_core.c
> new file mode 100644
> index 0000000000000..6f59ee43ccbbc
> --- /dev/null
> +++ b/net/core/fib_core.c
> @@ -0,0 +1,307 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +#include <linux/inetdevice.h>
> +#include <linux/types.h>
> +#include <net/addrconf.h>
> +#include <net/lwtunnel.h>
> +#include <net/route.h>

[Severity: Low]
Should this file keep GPL-2.0-or-later to match the files the code came fro=
m?

The functions and data moved verbatim into net/core/fib_core.c came from
net/ipv4/fib_semantics.c and net/ipv4/fib_frontend.c, which both use
GPL-2.0-or-later, so GPL-2.0-only unintentionally narrows the license tag.

[ ... ]

> +EXPORT_SYMBOL_GPL(ip_valid_fib_dump_req);

[Severity: Low]
Does net/core/fib_core.c need a direct #include <linux/export.h> for
EXPORT_SYMBOL_GPL()?  Omitting it relies on transitive header inclusion and
triggers a W=3D2 warning from scripts/misc-check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213142444.4623=
-1-fmancera@suse.de?part=3D9
