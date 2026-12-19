Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697053;
	b=TZEafpSmihElwO9S3H4Z0KthVP2abmyohmVfDE7D/5I3Ky26HUbRuQYIgZt9ZoZA9yQI
	 +q443cpIUjniTzi+YJGHpg9gYOfR6YfZwhXYZKzqkS3BsRzqyq177zxNpC1WOXby2y7Ca
	 V2n5QlbI88Mmgb22KsrEJw5GiH4r9ECNhhAFd/3JslhW8lN2iXSea+pv/vW/avbq7/D7p
	 /PbXeNoJE0z7P+9UvsP/ME+buiB7JzzQ9Ud5m0Ps5O6ZIHk3PDsABIanijCl54/3rQAB9
	 YUJ/iQ1DcQ5ebDsaQ4XDW/a06VwiZN8fP1RV1yzqgLm6K0JFkg2UPmAnnc/uI71KdEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697053;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:X-Clacks-Overhead:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=Kbt6fl6DjgC+Iubk9Rbj6CG+uiZ20HMbn2XYt8i77gU=;
	b=pR6GNn5/ktATcTal8DvJTP/Dz3qLU3j38HWu/rZ3t1AvMVyEqqNuPJiOR/NjH3rMPqJg
	 NYJzNE8mtRKU9hcK9M667qhZlIFtoU8LO3ia/HV/sQRlRKMclW4WvfrtGSUDFAoos6Sia
	 q/V5GQy0E9AOSoOnD54ADV80mi0NRhlVxVEG3thabwKe6Z1fhuYI8z4s8st1AgY6YzjZi
	 t9xSZUSpt0wLhvBKy1lI+CvZaBTKC5dQ9XLWgb0anCOe6GkA8yo6RhhnLnOT9rmQFH0eC
	 7mZI6Z4baoPWd5t1sv24QeUvZ5wqN+QrLxr2lxUanBwGv0wAv8oPrq+p5R2yEY61JRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ux6aDrxr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD0A606A32F;
	Sat, 19 Dec 2026 16:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ux6aDrxr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0851F000D9;
	Sat, 19 Dec 2026 16:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697053;
	bh=Kbt6fl6DjgC+Iubk9Rbj6CG+uiZ20HMbn2XYt8i77gU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Ux6aDrxre5+P7wyGbr+zuLCIhU7pP42enw+sO0700dg1i/INP7oUFZS62R8q0XBfv
	 9KOz4UBitzdZWEUmJWsK4i6qA7l5qWTVZd3YsGba+caCEQ0BQVSFzQVVPlwyWxbeAg
	 DvuVoj2vMaZ/ENKYr6AMRKVYvzdVgruXMwaPI7k05IVAwZemmuQGnNFzMDo1PZeNwX
	 D9bNMpdZ6watXRpg5fkP9Tud75FyZLfIhswFm1fsd41IpZI/Zs+J1HXO5wvIoC/MhQ
	 JWwV/gDJmqiuFQknTEcPBiIQPWOpEUbKtbi4SLI+YGPO+dB2S2h1LuHmgt5TAVke1L
	 kIXUaD4QCZkPw==
Received: by alrua-x1.borgediget.toke.dk (Postfix, from userid 1000)
	id B864DC169B4; Sat, 19 Dec 2026 17:17:29 +0100 (CET)
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Daniel Borkmann
 <daniel@iogearbox.net>, Nikolay Aleksandrov <razor@blackwall.org>,
 bpf@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer
 <hawk@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, Mykola Lysenko <mykolal@meta.com>, Willem de
 Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
In-Reply-To: <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com>
References: <20261217134102.1002987-1-razor@blackwall.org>
 <87h5gb948d.fsf@toke.dk>
 <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
 <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
 <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com>
X-Clacks-Overhead: GNU Terry Pratchett
Date: Sat, 19 Dec 2026 17:17:29 +0100
Message-ID: <877bh5ckiu.fsf@toke.dk>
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

"Alexei Starovoitov" <alexei.starovoitov@gmail.com> writes:

> On Fri, Dec 18, 2026 at 06:50 AM Daniel Borkmann <daniel@iogearbox.net> wrote:
>>> Alexei, Daniel: any preference between keeping the tcx model and Toke's defaults?
>>
>> strong preference on keeping the XDP model consistent with tcx, it would
>> be very awkward and confusing when mapping programs from XDP <-> tcx if
>> from uapi PoV on one side the _PASS semantics mean _NEXT. That libxdp has
>> chosen to establish such convention internally should not dictate the uapi
>> side given as mentioned this inconsistency will bite everyone consuming the
>> two attach flavors outside of libxdp, and I'd rather prefer if this can be
>> resolved in user space on libxdp side internally; you mentioned this can
>> be made configurable inside libxdp so I'd go that route or alternatively
>> if you make libxdp expose new APIs for multi-attach case.
>
> I cannot say that it's black and white,
> but keeping XDP mprog consistent with tcx and netkit
> does make sense.
>
> It forces each bpf prog to think of multi-prog setup.
> At the same time XDP_PASS being 'pass to whoever is next
> whether it's next prog or net stack, it's fine'.
> Also makes sense.
>
> I'd like to hear more pros and cons here.

In my mind there are basically two different categories of users of
multiple attachments:

(1) A single (logical) application splitting its processing between
    multiple programs. Here each XDP program is aware that they are part
    of chain and can make decisions about whether the chain should
    continue (e.g., "this packet does not need any of the processing
    later in the chain, so skip those and go straight to the stack").

(2) Running multiple independent applications on the same interface.
    Here, each XDP program neither knows or cares about what happens
    after it is done processing. Typically, the XDP program is only
    interested in a subset of packets and either drop or redirect those,
    passing everything on.

For category (1), splitting PASS and NEXT makes sense for steering the
flow through the chain; such applications are generally implemented by
some kind of chain calling today, so that translates.

For category (2), XDP_PASS is already used to signal "I don't care about
this packet, pass it up the stack", and multiple such programs can
semantically coexist just fine, except for the single-program limitation
we have today.

There's a substantial number of existing programs in category (2) and I
think the multi-prog mechanism should compose with those, without
requiring a flag day (so we should be able to freely mix applications
ported to the multi-prog aware API with those that haven't, with
arbitrary ordering).

Since both modes clearly have value in different deployments, how about
we just support both? An attach mode flag (BPF_F_CHAIN_ON_PASS?) can
select between them, and dispatcher code can chain or abort based on the
return code and the flag; this seems quite straight forward and
self-contained, so not something that will be that burdensome to support
down the road. We can introduce the same flag for TCX attachments[0] to
make the API consistent and be able to reuse the same multiprog
dispatcher later on.

This also has the added benefit that XDP programs attached via the
existing APIs (whether netlink or bpf_link) become just another program
in the chain, attached as if it set BPF_F_AFTER|BPF_F_CHAIN_ON_PASS, and
mprog-aware applications can attach before or after them however they
like. It also becomes trivial for libxdp to interoperate with mprog
attachments (we just set the flag).

(This email has already gotten quite long, so I'll reply to Nikolay's
mail separately.)

-Toke

[0] I'd prefer if the default was the opposite, but since we already
have the "pass short-circuits" semantics in TCX I guess that ship has
sailed if we want to preserve consistency.
