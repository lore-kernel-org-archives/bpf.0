Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530496;
	b=Kllevgit/SNiW0CIYQPFKgfBZ3KKjtltIIHyAX8ULf2Ib0P2ABUsyqwpQJv8flcZhz4s
	 XU3UWf+nrDDNuW/YeiqwnmOc4NXZ0XH1x1jyqP7gO07o/Ag97XcpRkSGtNveDHBJ0RSdQ
	 WehgyUfs2F9usLmv1OoU5g44TeFlcR7DngmEVKsvMf55b2TZjzY6KgszXyoRaDQw35Rfi
	 tC/ToRg1/pfErW3bdFJKD7g3lMtimK95a2w0et3oodXBS+pzlCXkyKtOuwKWp/4Pr8rGU
	 zV9WvGevWmmKt66dd1YL96Eo2+e3zL/33Ub14/HEgQgK5sMULgeV9QgxmhjBoUDuygA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530496;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:X-Clacks-Overhead:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=K/TgUbi+iW4kLaqffmwOz4hRfrV+sRwpiYI6kCdJL+U=;
	b=4KkCuiBuQ9ohgx5xi8TSL4PwetxZHzWoBA9hPbix38+cMOUGkOBnzSZ0r5IOvdp/X9OQ
	 eh8bZS+qNxJBNwg/SinGPx51E3e0HlSFeAd/hqzbMllxdnyyHY53JeKpI0uhy5e8c89Oo
	 gswbYgBfvkIXdg/QEWR+6eqZaG7ap06bcPmEC5jGeh9SCHGFn7op6ZgDjXNaL63JMztkc
	 yp6+uZl1l3H9wOK33CjqYSGR+7+YYxf7HBAlllVeMSKouTvI4HUvmv+Kmmiotc1mTLZ5j
	 gS9I6XFKhGc7TpiZfQLUzuM1qAarxJ44QxIbE2+gDTCLRGZR4vW/0x0aj+urNP7I2PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgPNG+tQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12758606A31D;
	Thu, 17 Dec 2026 18:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgPNG+tQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A8141F000D9;
	Thu, 17 Dec 2026 18:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530495;
	bh=K/TgUbi+iW4kLaqffmwOz4hRfrV+sRwpiYI6kCdJL+U=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=DgPNG+tQRYuRV4hZmuF3URmWGdgpClXo2VdzH3amXtCnA/OEMAsrp6c5KB+oVxb/J
	 8W0WBhJmxMnG5MNfZAxIxt+4BbrLeaeeUR+1F+vOFbygWbQgMLsQhWhKFaYG5BnF6Q
	 FcIBK5soPcCXpngn0Ltk5aqVD13piOVYE2USIwXqMNxeBKc/jsiog8G/v/+sPlvNLt
	 SjOeQ7a5Zh68hAH/NiW8XpjkHjasZ0Ro8VLItbGb0boS6Ef0owB3O9rWb1yE1jyzFw
	 xAyFnuPIyLwzIpfBIwA+1O3nq3+WMnp28fggsIMuYkGahpVgnxv68+q/OVvBajWmq9
	 1w3RqV3/BtSzA==
Received: by alrua-x1.borgediget.toke.dk (Postfix, from userid 1000)
	id 14F04C16925; Thu, 17 Dec 2026 19:00:50 +0100 (CET)
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>
To: Nikolay Aleksandrov <razor@blackwall.org>, bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard
 Brouer <hawk@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kumar
 Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko <mykolal@meta.com>,
 Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, Nikolay
 Aleksandrov <razor@blackwall.org>
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
X-Clacks-Overhead: GNU Terry Pratchett
Date: Thu, 17 Dec 2026 19:00:50 +0100
Message-ID: <87h5gb948d.fsf@toke.dk>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Nikolay Aleksandrov <razor@blackwall.org> writes:

> Hi,
> This series lets several BPF programs share the XDP hook of a network
> device.

Nice to see this - thank you for taking it up!

I have some comments on the design, though:

> 1. Links only, one attach type, the mode in link_create.
>    Links give each application ownership of its attachment and detach
>    automatically when the owner goes away, as with tcx and netkit. A
>    single BPF_XDP_INGRESS attach type is used because attach types are
>    scarce (BPF tokens track them in a 64-bit mask), and XDP already
>    names its modes with XDP_FLAGS_SKB_MODE and XDP_FLAGS_DRV_MODE.

I think link-only attachment for multiprog with the automatic detach on
close is fine, but we already have an XDP link type, so why do we need a
new one for this? We could just introduce the before/after options for
the existing link type, and default to attaching at the end of the chain
if they are not specified? That also gets rid of the artificial split
between these multi-attach progs and the "legacy" progs. See also below.

> 2. bpf_mprog for ordering, revisions and queries.
>    BPF_F_BEFORE/BPF_F_AFTER placement, expected_revision and
>    BPF_PROG_QUERY behave exactly as for tcx and netkit, and libbpf and
>    bpftool reuse their mprog support. Reusing bpf_mprog keeps the XDP
>    specific part small: the wrapper, the legacy slot and XDP_NEXT
>    (items 3-5).
>
> 3. A wrapper program installed through XDP_SETUP_PROG.
>    Drivers see one ordinary XDP program, so no driver changes are
>    needed, stacked devices such as bonds propagate it unchanged, and
>    driver reference counting stays the same. The chain state is
>    allocated together with the wrapper because a driver may hold the
>    wrapper after the device is unregistered.

This bit is very neat! :)

> 4. The legacy program keeps a dedicated slot and runs last.
>    Netlink and BPF_XDP link users need no opt-in and keep their verdict
>    semantics. A device with only a legacy program does not use the
>    wrapper, so its fast path is untouched, unless its driver refused
>    to reinstall the legacy program when the last link went away.
>
> 5. A new XDP_NEXT verdict.
>    Every existing verdict, XDP_PASS included, is terminal, so passing a
>    packet on needs its own verdict, mirroring TCX_NEXT. XDP_NEXT from
>    the last link runs the legacy program, or means XDP_PASS without one,
>    and bpf_redirect_map() accepts XDP_NEXT as its lookup failure action,
>    so an AF_XDP program can leave packets without a socket to the next
>    program.

I don't like this. The established convention in libxdp is that XDP_PASS
continues on to the next program (libxdp technically makes it
configurable, but in practice what we've seen is the XDP_PASS==next
program semantics). I can see the need for a program to be able to
specify that it wants to short-circuit the multi-prog logic in some rare
cases, but then let's make that the new code, and keep "XDP_PASS as
chain" the default.

This also helps with the incremental deployment issue: with the new
attach and return codes, all users need to update before they can be
part of the chain in arbitrary places.

As an example, say I install a DDOS protection application from a vendor
that uses XDP, and then I want to run my own program *after* that. With
the "legacy program always at the end" semantics of this series that is
not possible unless the vendor updates and explicitly supports is. But
if the existing program just becomes part of the chain, that is no
longer an issue, and all existing programs can seamlessly take advantage
of the mprog support. It also makes it quite straight-forward to make
libxdp just wrap this functionality when it is available (which was
always my plan :)).

-Toke
