Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796418609;
	b=vlOtwWNlu9x9Vdr8mour0qTt3ExiLWJQ+HlmSKyos1C/coUjJYgzbDWgdBPh0AxIu89m
	 lVtWuOdVtCFCrwSOmRXfS9PoP4coXNY3wnnSrx+l2OS1nYxl1JpewJ2TrO7DSsyQVJ9oK
	 u7YihKybtYa4Owo9rLAm+cjbSFkqkw+W1GhTUBZA+KWSdKVDRgWGKhwHsWMzNtScZescW
	 QnlAAvcqPG7B9U0ZtxzZ/T+Acf1yaLx7cl2aFT0WE4qGZgbuc5/ieCBzdXIwE9VlhRD2l
	 Ze4edw+NI5QY4XXoTqcpLTA4ogZXQzxlon4z93NyHo52gOSUEvanoA/yhqw2FsWj3tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DRL1WIXsTEoByAIyjnIU//AhXyK9Afsn4IoPeIzCwEg=;
	b=CAqonq8WLf5sN15Lpe1nVhXdHflZuZpdkTq1hUp1Fyi5McQxPLe+1ndC42mZIMcOt8Gy
	 c/EHu0vjhAi93Bur/9th31RCPoiIOUTkZYLwn0AAGakWoYFy4kh8qSIdLD6SDft7DLxhB
	 1KTpxWcEAOLBymmIUUvS6IcRcngRhdLO4nid8Ip7XPsDxS4XsNBSbMruYc8vrxUepgHza
	 QYdG4J5sE4vulJ5tlDHhptJUE6qcIA0jk1Jm59Rm/MMSDPGFJ6QEQJ4jCOMsS2xcPXNTj
	 Qh/lznfPNCvMDH7s29rTuwss44nP/8PQzHFy913n99ovyWCwoztqgJwoxNTPU2jrK3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C3kTZLbw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7C8606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 21:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F7C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C3kTZLbw
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so464a12.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 13:10:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796418607; cv=none;
        d=google.com; s=arc-20260327;
        b=eJrRTeRMH9VnkJmmjMeVcUtS3iRl+x/XbtVIm0PGsfnPB6UQHCQKz/jz749YpTTaqM
         MT0/E8dRz7W1ldwMcLao/LexBhlS7tDkgqge14eqqTxbTJaMISe9ToRzL27XM3L+Q7It
         c77R2DjRsq85GCaKiKvH0fwaLKZY0eh8c/cttd2bnb8pILHHAaw7Avn2bh6MPvavk3t3
         EoYK4tEjVs7feeb4mBeiTThguXPutVqB6xuMyMk+Pf9JgN9NDZz6X2vQ88q5jSMcACaE
         GtlzeM06zNL8wzMuyhWAxdWdIbHPXBCtupzohIGhnffjed7CNbIOQeLtEm7ZO8ApbWKI
         94Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DRL1WIXsTEoByAIyjnIU//AhXyK9Afsn4IoPeIzCwEg=;
        fh=2acSUVwdvj9zjy39yXJtzlKIe8VG2hjzZi4m2ytcUBQ=;
        b=gWop+gZbsgJvER/qUe57QhejYXY5TBh/qOYdrvoH14Vv1pFtG2o+PPOQHO56LFcL8g
         0AQwqVLR4J4XDUTusPwTOyFMekxRKqBt69KkIbPVFA9y1VDGUjAeUc15DEAlkPQJaghN
         Xn6Z6J7MI8JvsACdneN8tNvfg8oyRZRfsvwggsOq+WbA7mQCLe7K1qyjbToi1910JMjR
         musZKzYz38QpnX4uPsfbNL64Frt+/KWf6YYiE3cY0qoCHx+D12Os8Z9GZJFtjP/IILKE
         ReOYxzcYcQ0gSUxuvEFGtU/qxBST12/lIMZi9Y1e7xv7R3+cLxEMzp8eUJ15CuSaioS5
         JqXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796418607; x=1797023407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DRL1WIXsTEoByAIyjnIU//AhXyK9Afsn4IoPeIzCwEg=;
        b=C3kTZLbwYwaG9XKcrA5BWtrmN8MvwUfcLlZgO2h2oeY/OqvkB4Fhpyve7zvIdHigNm
         SY8ObNrlxlpgq67IAt1IzeqSe2/c7fQSb8Ci5kftRdtFjfILlQtbFu3IgC9wfUban2ee
         tm4Iej/ME/hQOSUOcsrRoSyO76oTzAgWnsIMVzhrDctxpSIs6XVkEERSV0yPGU3fA+wd
         JlwQotY37LMvEXM9LxzU2hz4aU1anTxgmeQX8OZFvJUD0TfeEtdKVaQ8LJB7ZdMZRPd4
         Fp6Z/eHKs9dRKnHNks0YvDUbtkyCtjzdU7ZEQePcmQ10cuo5PHZstf13ZPh5XQSIL5nq
         AJIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418607; x=1797023407;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DRL1WIXsTEoByAIyjnIU//AhXyK9Afsn4IoPeIzCwEg=;
        b=chg32v+PdfveyZ2pPYRQI+XgXxnIAQICYouHJ9ogvbV5nPtguQ4agj9hAIZBNSbdgF
         RIsv5D82DyyDGa8WOo47u3C/IBvWclql7cARsprH1V2w4i35jWBbL1CqvreBOcDn3NDR
         QIA2s+jFwrkicW/RMdHTXvvX+/lkGFcTLPRru9SA7OOpK3MJHUEK7lcKiPL07MKo/OCg
         kUzo+G8Wzdwj1k8G+el/OwEmlAXGSWPifGcbLjT/xjXCzWOiVRiwmzqpr6VUlbmfI4iP
         /6daH/O3jLb6wSRabpw0GhK0T7PkODIhPwsUAjKoV0u9vLuZIbyoXq2hknlXlfHaTMAF
         wWDA==
X-Forwarded-Encrypted: i=1; AL+hErHzDmXyIZf9dGdpysbehigRtQLb1Ix1iHHjRNW0ZfEICudikrmF98uJsAk7QTO/xUPbTeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm/H3a+Ij+BLJ1TeYft9AcTYZrUrSEiFVr4VL95Egmov1f5c2k
	yKAdwr3bXUScMj6HbQYTuTDLyRKpgTFgphLAbCejKJnoIPg9ONkl7g7qK5sR9MxtSD8se5uqkwi
	pM3TZuCKO4beypvn4MiQdtWG6pWWVYReCpjfTm/ov
X-Gm-Gg: AZFdTZdXNcKqSwU2Wg15E0xqGrEwKHT6D4LvZDYh3qcis8aa+QS09GbeVnn25u0LOtL
	sQ30LT+64YrSsdfpixYqMH4+/VMQ3bgj/QQ5k+lxd+5j5HGvq9+6+okIB2fb8fCi6rDjnr0vcfZ
	Q9SeJ+jzWHs2XNn9z4HMRmsMwgmNhR0wyc7ki7pkB6nuBHhMfEhTwn0vj1gOSG9Z9O074ND/Py8
	k2KSg1r3itT52mNDQ4JXieQcAifD2+chrVzb7adZHFWB3gG8lUNn3cWr6t/uZybpHxl5JpwR6bU
	JSnk5lz8PKVm0GDWxWclYDA34kEd/ecgsPddL4QfK/Pt3fdD7uKTIe/JKymJFwgaT9Zui4PIgwj
	Pc0f52M4GImsi01B7PE83nTWl88rH3JHBzZw+m2QHAHfvtKT3pcjYYFLgDB0=
X-Received: by 2002:a05:6402:210e:b0:6bc:c231:f8e3 with SMTP id
 4fb4d7f45d1cf-6bcde165038mr1267a12.24.1796418606590; Fri, 04 Dec 2026
 13:10:06 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <26a527b0c0dc802b38a8a25081a101b4e3263841.1796329894.git.tavip@google.com>
 <CAHS8izPw=qOtHNvWQAA=2KwmaB97y4VmKhcMmyrr_3-hCA9=4A@mail.gmail.com>
In-Reply-To: <CAHS8izPw=qOtHNvWQAA=2KwmaB97y4VmKhcMmyrr_3-hCA9=4A@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 13:09:54 -0800
X-Gm-Features: Aa3M54rgyEfJWDdhbOHKKLAbQ_BWk4zSEeLMZidH9I9uiYer-sA-6fmW9D7lAik
Message-ID: <CAGWr4cQEwWaskvQ2CPut2ySwJAeu5DrearaTR1UKdZN1qAruiQ@mail.gmail.com>
Subject: Re: [PATCH net 03/10] inet: frag: reject fragments with mixed
 readability in reassembly
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Edward Cree <ecree.xilinx@gmail.com>, 
	bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 10:38=E2=80=AFAM Mina Almasry <almasrymina@google.co=
m> wrote:
>
> On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com=
> wrote:
> >
> > A reassembled skb keeps the head fragment's unreadable bit while chaini=
ng
> > subsequent fragments onto frag_list. Upper-layer socket receive paths
> > dispatch based on skb_frags_readable() of the head skb (for example,
> > tcp_recvmsg_locked() routes to skb_copy_datagram_msg() vs.
> > tcp_recvmsg_dmabuf()), and require uniform readability across all
> > frag_list entries. Mixing readable and unreadable fragments in the same
> > reassembly queue (for example, when fragments split across a devmem que=
ue
> > and a normal queue, or when a size-threshold spill places only larger
> > fragments in unreadable netmem) produces a mixed-readability reassemble=
d
> > skb that fails on delivery with -EFAULT or -ENODEV.
> >
> > Reject a fragment in inet_frag_queue_insert() when its readability
> > differs from the fragments already in the queue, mirroring
> > IPFRAG_MIXED_SECPATH, while continuing to allow uniformly unreadable
> > fragments to reassemble. Also propagate head->unreadable to the wrapper
> > skb allocated by inet_frag_reasm_prepare() when the first fragment
> > already carries a frag_list.
> >
> > This issue was found by code inspection while developing per-socket
> > devmem RX and reproduced and verified with the accompanying net_test
> > KUnit tests.
> >
> > Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> > Assisted-by: LLM
> > Signed-off-by: Octavian Purdila <tavip@google.com>
> > ---
> >  include/net/inet_frag.h  |  1 +
> >  net/ipv4/inet_fragment.c | 13 ++++++++++---
> >  2 files changed, 11 insertions(+), 3 deletions(-)
> >
> > diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
> > index c1fb419a9cf03..668cb042b36b3 100644
> > --- a/include/net/inet_frag.h
> > +++ b/include/net/inet_frag.h
> > @@ -175,6 +175,7 @@ extern const u8 ip_frag_ecn_table[16];
> >  #define IPFRAG_OVERLAP 2
> >  #define IPFRAG_MIXED_SECPATH   3
> >  #define IPFRAG_TOOBIG  4
> > +#define IPFRAG_MIXED_READABILITY       5
> >
> >  /* Max sum of the truesize of fragments in a queue. This keeps the sum=
s
> >   * done in inet_frag_reasm_prepare() and inet_frag_reasm_finish() well
> > diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> > index f330d0a398233..caf07cf1a411c 100644
> > --- a/net/ipv4/inet_fragment.c
> > +++ b/net/ipv4/inet_fragment.c
> > @@ -444,9 +444,15 @@ int inet_frag_queue_insert(struct inet_frag_queue =
*q, struct sk_buff *skb,
> >  {
> >         struct sk_buff *last =3D q->fragments_tail;
> >
> > -       /* The reassembled skb keeps the first fragment's secpath. */
> > -       if (last && !secpath_equal(last, skb))
> > -               return IPFRAG_MIXED_SECPATH;
> > +       /* The reassembled skb keeps the first fragment's secpath and
> > +        * readability state.
> > +        */
> > +       if (last) {
> > +               if (!secpath_equal(last, skb))
> > +                       return IPFRAG_MIXED_SECPATH;
> > +               if (skb_frags_readable(last) !=3D skb_frags_readable(sk=
b))
> > +                       return IPFRAG_MIXED_READABILITY;
> > +       }
> >
>
> I think this regresses io_uring zcrx for fragmented TCP datagrams?
> Unlike tcp_recvmsg_locked() / tcp_recvmsg_dmabuf(), io_zcrx_recv_skb()
> -> io_zcrx_recv_frag() actually handles readability per-frag (it falls
> back to io_zcrx_copy_frag() when !skb_frag_is_net_iov(frag)) and walks
> frag_list recursively. I don't think we want to regress that.
>

I hadn't considered io_zcrx_recv_frag() handling per-frag readability
across frag_list, thanks for pointing this out.

The underlying issue on a readable head + unreadable frag_list entry
is that head->unreadable stays 0, so __pskb_pull_tail() skips its
!skb_frags_readable(skb) check and hits BUG_ON(skb_copy_bits()).

If we instead propagate head->unreadable |=3D skb->unreadable in
inet_frag_reasm_finish() and clone->unreadable =3D head->unreadable in
inet_frag_reasm_prepare() plus guarding
skb_frag_is_net_iov(&shinfo->frags[0]) in
validate_xmit_unreadable_skb(), io_zcrx_recv_skb() continues to handle
mixed frag_list datagrams per-frag while preventing the BUG_ON().

What do you think?



> --
> Thanks,
> Mina
