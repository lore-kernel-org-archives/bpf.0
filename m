Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701953;
	b=Ouw+uKIXUcxie29wIII9EJ33nXMJBVZHV6pPmO1eO5+rbPTymgqnJjZRYtXidzLS+aiA
	 XV6rWeYpTG8ZLqhjrz7iKwe5v3+DAMIAizRxm8p//3134kblGVoWWbSReDzByAAgQI82i
	 embF4DHj1ZjQ498qtF2UXVba+L+oQZ/95t+z8h+ejWw1uEaweXPyTWTDeiaKgBOgwPEaA
	 PEZveuHVjmjzAP1HV4QkN952A627GonOZcA3WLQczfGIEybZUB1bJsvAjCc082ZxA19Bd
	 1QtRdkKZLD+EbVTwQRywLQLkdCHw7YmMvq3w3xPmWVSnNgbL7RGolQMxeV7nPbsP6mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701953;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:X-Clacks-Overhead:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=EeDQejOPGskIOkbyJwgXB/YBXgMhr6v0jG8VQtK35N4=;
	b=Iaar8cyGrzGQO4h6lQhpX+fAtdgwN7SAZQYkEoS++J9SFi9Xeg63nXEsnOSpk4rHk7S9
	 uwNpIhBH9nIXuq2Ihunr+b8fJSvDF1GSgw+PDW2YrV48AhBBpoN6H6PwfDBecdqGbPB2B
	 2bNrntpz3V78gzCWFSM2hlCGlPqJ6amKbRKf2p9UpYHYmnhgu/DJvQo3ioYBdlZfb1Ob6
	 KgSM2ZuuOR6k3B/+LlbqPGuZLYywGZaa/FoV2Dt8ll0/cCf2S47+J5wXC8jhqmUblRBKC
	 vzjh2gpi6Xg5xBWKnRJFu9zq4cnvW0GoPn2lUVLrqtWmkaS9ELYZn1G88eVq7MDDWSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPvbbkNk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6253606A32F;
	Sat, 19 Dec 2026 17:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPvbbkNk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44FE01F000D9;
	Sat, 19 Dec 2026 17:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797701953;
	bh=EeDQejOPGskIOkbyJwgXB/YBXgMhr6v0jG8VQtK35N4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=SPvbbkNkhEhzD0tgUk7+0yXjTVYTEz+0iNgkDP4K6LXDuLLNUUSbOqnDtKfoLjat6
	 iRwSfA791rmY0498NYkHj5weJJXfbMK1997Igp7mJKkzK6nCiAQRA4Uxyxyiptw5Ff
	 plRBjolQoK3NRua/to+SE2ueXAWFPjc0zqVoZCBSC4RjwwvdrrTp5BgBzLSl1nMO9U
	 qgkOmcvVMxL4mIwTfeRr3KUiKVeNEz/ejf4GnuWHDO66dlbsgm3iuBvLvR6VNBf2Wx
	 1MPBen69aFmQIv+HcqQB5AVTXhbbbc5FoL66pUU1Z6/FfYoi2Gs9PvakNf2VqTl63u
	 ZFPPZYlTA4XMA==
Received: by alrua-x1.borgediget.toke.dk (Postfix, from userid 1000)
	id D0102C169D9; Sat, 19 Dec 2026 18:39:09 +0100 (CET)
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
In-Reply-To: <DNOVMBKY3OGU.3G5FE7701Y9L0@gmail.com>
References: <20261217134102.1002987-1-razor@blackwall.org>
 <87h5gb948d.fsf@toke.dk>
 <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
 <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
 <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com> <877bh5ckiu.fsf@toke.dk>
 <DNOVMBKY3OGU.3G5FE7701Y9L0@gmail.com>
X-Clacks-Overhead: GNU Terry Pratchett
Date: Sat, 19 Dec 2026 18:39:09 +0100
Message-ID: <87pkuxb26a.fsf@toke.dk>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

"Alexei Starovoitov" <alexei.starovoitov@gmail.com> writes:

> On Sat, Dec 19, 2026 at 08:17 AM Toke H=C3=B8iland-J=C3=B8rgensen <toke@k=
ernel.org> wrote:
>> Since both modes clearly have value in different deployments, how about
>> we just support both? An attach mode flag (BPF_F_CHAIN_ON_PASS?) can
>> select between them, and dispatcher code can chain or abort based on the
>> return code and the flag;
>
> I like it. You meant something like:
>
>   if (act =3D=3D XDP_NEXT || (act =3D=3D XDP_PASS && chain_on_pass))
>           continue;
>   return act;

Yup, exactly!

>> We can introduce the same flag for TCX attachments[0] to
>> make the API consistent and be able to reuse the same multiprog
>> dispatcher later on.
>
> Let's not. tc progs had TC_ACT_UNSPEC long before tcx.
> No need to add uapi just for symmetry.

Alright, fine with me.

>> This also has the added benefit that XDP programs attached via the
>> existing APIs (whether netlink or bpf_link) become just another program
>> in the chain, attached as if it set BPF_F_AFTER|BPF_F_CHAIN_ON_PASS, and
>> mprog-aware applications can attach before or after them however they
>> like.
>
> I'd rather keep the legacy prog last and its verdict final.
> Those apps didn't opt in and have no way to ask for a position,
> so the order would depend on who attached first.

Yeah, it would, but the system administrator can control that through
service startup order. And any app in the "XDP_PASS means I'm done"
category would not have any opinion about the order anyway, so in most
cases they'd end up with global append (or prepend) anyway?

If an app doesn't care about what happens to packets it's not interested
in, why should it change to the mprog API in the first place? The only
incentive then is to be a good citizen to interoperate with other
applications.

Whereas if another program can just attach itself after, you don't have
to wait until (for example) your IDS updates to the mprog API to attach
your own application after it.

-Toke
