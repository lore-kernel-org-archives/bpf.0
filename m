Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995102;
	b=ZpxMtIdhS42nbTOeg7TD3S22XRPGJ4QWLkR76G2yEmXuFGgxPz+5/ldiNjfrRXnRtTeM
	 y6BIBxaZVlDphGt0l0SFfuKThwGxnejr8WcZNYk8t5tFq2t5RJQXjXhT95mT3Q66ED1dv
	 PCJSfbIo5meuD8ciAs9+i2kdKzkJbAcF/RfVsA7kWg298y6zlRzT0lSMGUnb8hI/hgpqL
	 XLTNz+nGtKsUnChwlZUP9f5rmk3NN5rEXXfCYfVQD3tcUop81tJ2Gp5kgsriesFjYGN6G
	 glzahZrCQ1X2Lueki/HB2uqvkOIt5Qx/ONI3Xx0tXBEDpiwTzqfy3yyIOyjYHPkY6rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995102;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7uiOMcAc2e7y4wtvRb2GStKNRpOt/7V0N1IHKdJQVNk=;
	b=pfQUioRiBMejmnmmrViUDNtPC7dRe9UYXkWKymA8/7OHO6g8JLDVh0B4Q9YBGQUGLyNE
	 hSdQsUZj6kQnxjSA5S929iiR9FDCPzyXqFw7Sqz9DZhm+8VGaYBasjPXm1Bh7/sixzncc
	 48LnT4qSvkPaIdIy1DgVtRFVvJK+W73aycqIlyqfclC9znEgDfaLt6zTuHZwedNX0UIet
	 wX9INoZQCtEN7pZVIcLYmfjnrFPkyW/Q6Unb0/A1RDgfLJY9+x6iteGTSUwPxzukD9sDO
	 m5hQtUdQUZR296LjCelLsMvKi8Nx6miSc+yj0zjrihVNP38t4k1Cox8EiMsP+u5Gttw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mndV7BDU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA722606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mndV7BDU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BA8B1F0092B;
	Fri, 11 Dec 2026 13:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995102;
	bh=7uiOMcAc2e7y4wtvRb2GStKNRpOt/7V0N1IHKdJQVNk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mndV7BDUzbxZA9FLOv1G2PZ8LOa9InNp7PXjo1X5fB3aydAwGKX734XmE4l6KexUE
	 N33PxyCOuMJp/fhf6B7xcXRfInTGkIatQxrMChnd+s/f3nuPxe/I47i0gCHmDfV7LD
	 thxugXKB9qtg+ZkBe11p1BO9hHclVS+Zzl8FjF59wc+VH231ZzVB/NvoVwFACtzji6
	 cDBN78pXiq8tR0zqtJjOIwfMczHnMpouPshRgdnLe1UeKEQaeE2zrkjLM7UIkamtxe
	 EYkKtVrMqyFt0mvw0v1PnHD0l4TjbHtY9JofRiOmJFIUQOFrrdScUlKvz9oUorfBEl
	 t8ZtUUW9y0hZg==
Message-ID: <sashiko-outbox-263486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 08/15] net: run the legacy XDP program after
 multi links
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolay Aleksandrov" <razor@blackwall.org>, bpf@vger.kernel.org
In-Reply-To: <20261211123044.4037985-9-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-9-razor@blackwall.org>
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
Date: Fri, 11 Dec 2026 13:18:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: xdp_mprog_detach_link() retains wrapper when only legacy
  XDP remains
- [Medium] net: SKB xdp_mprog wrapper permanently drops xdp_has_frags on
  legacy prog
- [Low] bpf: non-standard multi-line comment style in
  xdp_mprog_snapshot_build()
--

commit 92743024c83e2941d1df63f4aceee1107a53cff8
Author: Nikolay Aleksandrov <razor@blackwall.org>

net: run the legacy XDP program after multi links

This commit allows a legacy XDP program to coexist with XDP multi links
in the same mode by running the legacy program at the tail of the multi
chain snapshot and keeping the wrapper installed until both are removed.

> diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
> index bc59e6045b0b3..b03f715746670 100644
> --- a/net/core/xdp_mprog.c
> +++ b/net/core/xdp_mprog.c

[ ... ]

> @@ -106,6 +109,13 @@ xdp_mprog_snapshot_build(struct xdp_mprog *chain, st=
ruct bpf_mprog_entry *entry)
>  	next->count =3D 0;
>  	bpf_mprog_foreach_prog(entry, fp, prog)
>  		next->progs[next->count++] =3D prog;
> +	if (legacy)
> +		next->progs[next->count++] =3D legacy;
> +	/* Preserve legacy verdicts, including an invalid return value that
> +	 * happens to equal XDP_NEXT
> +	 */

[Severity: Low]
This isn't a bug, but BPF/XDP code uses the multi-line comment style with
the opening /* on its own line rather than text on the same line.

[ ... ]

> @@ -289,9 +304,10 @@ void xdp_mprog_detach_link(struct net_device *dev, s=
truct bpf_xdp_link *link)
>  					  &link->link, 0, 0, 0)))
>  		return;
> =20
> -	empty =3D !bpf_mprog_total(entry);
> +	legacy =3D dev_xdp_prog(dev, mode);
> +	empty =3D !bpf_mprog_total(entry) && !legacy;
>  	if (!empty) {
> -		next =3D xdp_mprog_snapshot_build(chain, entry);
> +		next =3D xdp_mprog_snapshot_build(chain, entry, legacy);
>  		xdp_mprog_publish(chain, next);
>  	}
>  	chain->entry =3D entry;

[Severity: Medium]
Should xdp_mprog_detach_link() try to reinstall the legacy program directly
into the driver when the last multi link detaches, rather than keeping
chain->wrapper installed permanently?

After a transient multi link attaches and detaches alongside a legacy XDP
program, every RX packet permanently pays a double BPF_DISPATCHER(xdp)
dispatch, RCU dereference, and trampoline (or a retpoline indirect call
plus two discarded sched_clock() calls when bpf_stats_enabled_key is on).

Because BPF_DISPATCHER(xdp) deduplicates by struct bpf_prog pointer across
48 global slots, each retained wrapper holds two slots (chain->wrapper and
snapshot->image) even when devices share one legacy program, exhausting
all slots across 24 devices with zero multi links left.

Eventual legacy teardown also incurs three synchronous RCU grace periods
under rtnl_lock instead of one.  Trying to reinstall legacy via
dev_xdp_install() and falling back to the 1-program snapshot only on
driver error would avoid this regression.

[Severity: Medium]
Can detaching the last XDP_MODE_SKB multi link leave a legacy
xdp_has_frags program permanently without fragment support?

net/core/xdp_mprog.c:xdp_mprog_install() {
	...
	chain->wrapper->aux->xdp_has_frags =3D mode =3D=3D XDP_MODE_DRV &&
					    next->progs[0]->aux->xdp_has_frags;
	...
}

Once a multi link attaches in XDP_MODE_SKB alongside a legacy
xdp_has_frags program, chain->wrapper is installed into dev->xdp_prog with
xdp_has_frags cleared and stays there even after all multi links detach
(despite generic_xdp_install() being infallible).

As a result, skb_cow_data_for_xdp() returns -EINVAL and
netif_skb_check_for_xdp() permanently falls back from skb_pp_cow_data() to
pskb_expand_head(..., GFP_ATOMIC) plus skb_linearize() on every nonlinear,
cloned, or short-headroom SKB.

dev_xdp_sb_prog_count() also sees the wrapper and reports 1, causing
ethnl_set_rings() to reject ETHTOOL_TCP_DATA_SPLIT_ENABLED even when no
multi links remain attached.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211123044.4037=
985-1-razor@blackwall.org?part=3D8
