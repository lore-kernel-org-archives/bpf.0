Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265608;
	b=MrQ9W7rmQNVuXaUUvznB9AwGbY58NBjtQN3EDvBGXBRkoiMJa/ec5t/m7PYF7EoGzBE3
	 fEcMMODOlv8Bv8f581fQ4HZCZD2KUBe1dR9awD8TQUmAo6ZXH+zagSZRwgz8Hv4OU20Jl
	 5HfhPxIZdo7VJXOLGeRCIA344yy2Fgu+FpFPlPC/5GvL/C8/V4PwAUfk4eqITlNViuDdO
	 zABLMbr6wZV/86EQFDZ/94hGZuiBdT8AMHKwkTfpdzS1u6E81kp6I2wHnVi41aIvWIoVv
	 vupTEnIEBsv4X0D5Ereai8adwFP55NlQ+8lwjtQiuOBVuAmDOogX2UAWWhUJxKu39JA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
	b=g091/zMO9lCaH6I759EQ6T5r5pa7lXhhtBZ3aUHC21r3aJEtxcuo9EDf7xXNd33mL6Lj
	 h4Zm6pL4sQh5iQOidEeIWlnpr0wgmF9ID0gICdvJM1tn1GxA9J/SlAqgxGLr6SLcvJxWT
	 /NHhsDo114ezXlv8QYLYokTH8vf84xTRR62sz44QMY9QuVbqoMKEOpA2CUDiUx4GYPIk2
	 JNEO/X3O1yba7OkwspcU7lScCQ3tUhyDCq8Lj+/upq0DXtGGyK8fppfKza22Dn62/K3an
	 /ehry0LthopqMyLu3K6g2A3WH9K+vNWn2qaxDmDP/9mqRc50QnQMXYxyH2C+pAYLkoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rg9i2nwj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF182606A688
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 02:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF182606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rg9i2nwj
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso3389813e87.3
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 18:40:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265606; cv=none;
        d=google.com; s=arc-20260327;
        b=UuacvjZhnM9Nq/MUDBHx2gCGVA8IISBFmnOFXn1sgHf23C0nsZxPhFyoFZoaaQ/hr6
         GP7C50uMrc4YVyxB9+5006Zcvs2keR8Ggd8lSXx+O8bmA60L1e00ma5ardQgWT7ipOCW
         1xGGGaGEXbzKGKIy+OrTvUneaD1xc4eZeYfmpq2mAtxxh7kNFxoYIxYgBsCqVOUIGc74
         QScvt4/h0Uchfqq3W7bZ3FcGXaaaUC1WMCTguS79jFijTuIkDWTlBcmE8SzUvKpKgGfa
         pKyKYWLd6KRtZDN5BzCsfh5NjwpUgLScaplQH0ynXheNveKlhDVK1GCm7jb+KaZ5iVkq
         rIeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
        fh=/0P023cxXqXDVqAqN8yCSqa+9g8Km8D1rdoUp0mALh8=;
        b=qzNzFaOQhrHqLh5XZUrOfRrBjCeERPaWFlOkNPzICIMsz6o501sMhTJ4mlATv/kmvC
         Md7lA5R+XiVzC73FNDGVF53kOLzvFS8M8IChO2AN0NeuL3WKR3yMVjbVuQ33QaR16+Y4
         qA3cvX3n0EVLU6ia4iYanJzidKRibE7ZU8l6I1zGufwY6W42oNEgvWPP2hGtnO5uaW6G
         DF+qFI3TkbgFdJYP7SMD8J1FDTwGn/LMohjnG7lzfXiswP7fwpt5uJKu8hQyrJPkxuCS
         A3lyQZVvJvuSQV4SwCvAAwf5Zb/rD7hQJXjLJAKj9V4X4cn2Y6aF6YTPC+lv9YFMKEnN
         2Sgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796265606; x=1796870406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
        b=Rg9i2nwjfrndOG//G6QcF1TB/zW3oDX3UCVIuadxovQQiHX0imnfVrxSrqSctsICqI
         7V/t8UOwkSX38KzigpNntih+O/dX9XQOs8BIinUHXpxKgGqdDeVXjbL3U7fBP7aYkJga
         s6/krzLV8BXBY9WksOltV9iug55fZWnaPN2frj2B2yWQw/OW1Rn6DfU9U0Z6uHeHSmqw
         FG8Q4AvPylawF3WTMgAStaJYw40Gg/z50ZSGLgU+MICgxEw3zqVgDCdfxlwIbqnOF1iZ
         rhM7/ojde73n+nGGkWJuH2mpMK49S8Ss2F2HyvTBOKyH2wneu4cj4iMVZQhTQb3bLS6s
         6sVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265606; x=1796870406;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
        b=lOrJ+iI1k2oHOhrqBIWyXnzkfZEl8gXiUwyzz44JMpoJO3sforiX1ja9C7JmgXEPtL
         dIaVX6t+Jd9h0efHbC+X72W9cvRdFSjupxixVxHwo4+hF6rKSFiyldk4bZuT8iZaIFTN
         fM6JlCBPtrLy6BSBp9U2vY0ecazoTjbq2Zf3Vg5NKCIO707QRStfSucI4GPBrykRyoca
         QMLwNPDIEN5I9+1mIqZuAQMG7vbC3jwIVvapRXCyM68SLFAaAp5Ij1LyxYm3r9N6VNWK
         ci+A5GRiwLX5K98W+xnyuTW/DLG2Kr00AtsHnuohTy26iPYeHZU13wAMIBgmoSzM9tYN
         MDhg==
X-Forwarded-Encrypted: i=1; AL+hErGI6hpedK1/J//o2C9NxnNpHVbJhRYOaPMJ5HfevHZt4TQEXm0DXa1uMkp3JVu+YlzXh10=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WsE9Y3IMxvTiEsJZTfKla1KS4rl/zEYdJG4OtVKbIHbApO4Td
	LkVwGM/f02L6+Jtq5wu0C0itUcJcDKpGYVrKSMUSim6e0gXd6bqeshvrzq9pLixnHIeUzAUo8oO
	SQs8/TB2POeRxaUjIR9Zboi91OAYx8mOJLoVQWxZY
X-Gm-Gg: AZFdTZf/hXjGnmLwh64/i4y3zy+RMuVvcccJLXHMZ/9/wNoq4KJjaxssVtUzKEALVMz
	EVvQpI1cF7/i1o04o14ZwejuJK+0+3Z/GVq9vWaYVQMX1OXqNFjvBRAWqD9xYRLZ6sdEzyNP7/b
	eqnXMbUU9uYamNCQ//PiMcP5Ty/q+WP4hGLnuMjiPL2Wv72LKMtqJqdr0Ukl6+oRd/79KPDpw68
	HmYZtCxv75xPuGpVqQHjLTdz3J7cqw7ZxPTqof664rayd9zYKXlSd1BF250qR2JT3teDOxOks+A
	GFSZ9kBFEhYyr3WYLujzmndn99gybqGPUliDSJUSHYC9Bjs45ZXWKyPAEIbiu9+r4/D6SmDbLU0
	g77/Ja56FPz9jgaY2v1CkA1FYN+YPw+HvCGDBxgBZ+fYUSzCQov6ySMcYmlXKqfUXfnejxsbpI/
	qnRDlByIjpKVCypLoVFDWQdZIe0Hgzv/Fq4+j6myszgn/QgCVc7FfqYK+y7IJHP6v9lkcrTm4Rp
	Ap8Nqgz4VMrw467QcLHi5+NvpukT0M74I8=
X-Received: by 2002:a05:6512:1111:b0:5bf:a172:db47 with SMTP id
 2adb3069b0e04-5c1bc7fbf6emr12441297e87.16.1796265605852; Wed, 02 Dec 2026
 18:40:05 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124175824.60470-1-tianyi@cloudflare.com> <20261124175824.60470-7-tianyi@cloudflare.com>
In-Reply-To: <20261124175824.60470-7-tianyi@cloudflare.com>
From: Willem de Bruijn <willemb@google.com>
Date: Wed, 2 Dec 2026 21:39:28 -0500
X-Gm-Features: Aa3M54pUL0-_11ekcuK48zGg6OaMwC5q2CpQbcdMNCK3nvuwc624w4MnzMOnqHk
Message-ID: <CA+FuTSfgrjqro7OqikziNVXZBKzuTtYPV3C9fGC4DT6iJ5XK1g@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/11] bpf, tcx: Set tx_extra_headroom from a
 decl tag on egress programs
To: Tianyi Gao <tianyi@cloudflare.com>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>, David Keogh <dkeogh@amazon.com>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	David Woodhouse <dwmw2@infradead.org>, Dragos Tatulea <dtatulea@nvidia.com>, 
	Nimrod Oren <noren@nvidia.com>, Alasdair McWilliam <alasdair@mcwilliam.dev>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Magnus Karlsson <magnus.karlsson@intel.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Alexei Starovoitov <ast@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Breno Leitao <leitao@debian.org>, 
	=?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>, 
	Danielle Ratson <danieller@nvidia.com>, Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	kernel-team@cloudflare.com, nh-open-source@amazon.com, 
	Stephen Hemminger <stephen@networkplumber.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"Remy D. Farley" <one-d-wide@protonmail.com>, Amery Hung <ameryhung@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Andy Roulin <aroulin@nvidia.com>, 
	Anil Kaushik <anilkaushikwireless@gmail.com>, Demos Ra <demosthenes.ra@gmail.com>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Hangbin Liu <hangbin.liu@linux.dev>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Joe Damato <joe@dama.to>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Li RongQing <lirongqing@baidu.com>, 
	Louis Scalbert <louis.scalbert@6wind.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Martin Karsten <mkarsten@uwaterloo.ca>, 
	Matt Bobrowski <mattbobrowski@google.com>, Michael Bommarito <michael.bommarito@gmail.com>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, Song Liu <song@kernel.org>, 
	Thorsten Leemhuis <linux@leemhuis.info>, Wang Zhan <wang.zhan@smartx.com>, 
	Yonghong Song <yonghong.song@linux.dev>, Zhou Qiuyue <n0ps1edzz@gmail.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jeff Layton <jlayton@kernel.org>, 
	Tianyi Gao <tianyi.gao@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:59=E2=80=AFPM Tianyi Gao <tianyi@cloudflare.com>=
 wrote:
>
> A program at TC egress can push headers, for example to encapsulate a
> packet. A locally generated UDP, raw or AF_PACKET packet gets only
> LL_RESERVED_SPACE() of headroom, so bpf_skb_adjust_room() reallocates
> every such packet.
>
> The kernel cannot know how many bytes a program pushes. Let the program
> declare it with a BTF decl tag on its main function:
>
>         SEC("tcx/egress")
>         __attribute__((btf_decl_tag("tx_extra_headroom:64")))
>         int prog(struct __sk_buff *skb)
>
> The verifier parses the tag when the program is loaded, as it does for
> "exception_callback:", and stores the value in struct bpf_prog_aux. The
> new field fills a hole after freplace_link_cnt, so struct bpf_prog_aux
> does not grow. The verifier rejects the program if the tag does not
> parse or exceeds NETDEV_TX_EXTRA_HEADROOM_MAX (512 bytes).
> tx_extra_headroom is then recalculated with
> netdev_update_tx_extra_headroom() under RTNL whenever an egress program
> is attached, detached or replaced.
>
> The egress programs of a device run one after another, so the headers
> that they push can add up. Their tags are summed and added to the
> headroom for XDP on the veth peer. The total is capped at
> NETDEV_TX_EXTRA_HEADROOM_MAX.
>
> Tags on programs at tcx ingress, on tail call targets and on freplace
> programs are ignored, like "exception_callback:" on subprogs. An ingress
> program does not see transmitted packets. A tail call target or a
> freplace program is never attached at tcx, so its tag is never added.
> The tag on the attached program covers the whole chain.
>
> Only tcx is supported. A cls_bpf filter is attached to a tc block,
> which can be shared by several devices.
>
> Suggested-by: Dragos Tatulea <dtatulea@nvidia.com>
> Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>

This probably needs an Ack from the BPF maintainers.

Same for patch 8 which is all tools/testing/selftests/bpf
