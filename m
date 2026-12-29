Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798517788;
	b=1ZzJhBBldkr7H14G+O9y+lUqNickzxjJaCcOg1FrFPU0OoCdYCVi2chl7auK+KZcbdLj
	 FU5DjNoR9woQMcBzQirTWofw5ZUILAOfiELWJljesXVrr2bKFwonM5fhmkl5KNtQ9wVlH
	 2LCXrJDa/2EnbXGw04IHlo+c/I5dmS5KdNMZxGQIoJHRbIXr8LarUEli52VkbWzxyCasZ
	 uYrfPtuyfxwiyd6tLDhD0hH30Gmbl3VUGGezlYhCkl6LCp25LRMpX/S3DIt4f/xCnlaZh
	 qO884RN8O4bLVP3xPs6L4U1L2HSiPY+0+4njuSUswVzuorZbYrEc557sGiG5fMbIWFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=J9uv/cmKipQiY8s7iuqw1Ikft8nD5NST/kXteZe2swI=;
	b=wCMS8F+8VGvj0wOwbLTNjptu43AKOVKWPafEn1Yl2zz/keGxtHAn091TbpvqCTJFkE60
	 CWUiNuvIMA7JZdoxyHYCxfc2S0ZS39xGXUToSO1m82XczE/i5VRnUPvhBn+nXt9OfMQtV
	 yV7asmMsc6tuRyCG+K4GGxA0a8qV/+Uij07MqSe71+p0JHM6vmAZhTnigtrM5KMuJMoAo
	 QWBLsngXpGja3UcenzYWCODg/PZkuxqm2b1UmGM4fCMc8Jv49wZB5j+qpXzYsxCAZPij5
	 FXxxsMTcdCwxTnehV/b15Or/azqK7SKZzWZ/4Wh/nvLsetmQwCQ44b3eGcPUmF15Cgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cd0BmITk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8535606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 04:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8535606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cd0BmITk
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6de3cd256a3so1258684a12.0
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 20:16:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798517786; cv=none;
        d=google.com; s=arc-20260327;
        b=Esr853aYiaInW77WGqnjgI7mZLExkerqCQsrzCNxpVfGhgpp5v8ufUL/qP6CpK+kqi
         pS+QRapTZpCv5gYpKyll4+d8Wt0zhd79XoMVWxb8Sn+XLQHfe97ouBYWMMmhddMHKxeL
         SSoo8TwSwFk2TQiU/L0Dh7e//KurnclVC9Lu/efekhEXFkNfLERPJ4nx7/SGGiSTYGcK
         3+j+ayu0TfP8dpp5wcDAsBeY/wFqwqYSASRR5U1rV1nPPlHddfYrqe8CprnzV83xkkX3
         brpClpuj4kekRWWDfwTpXT6WckcedLSVBzZ9iX6hor63zFOp3uqPyZLHugCqsZCxknQc
         fPGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=J9uv/cmKipQiY8s7iuqw1Ikft8nD5NST/kXteZe2swI=;
        fh=59GIK399crh9cgFw/lG8xt4VtYeVuS+krS8AKo+W1QA=;
        b=afq3pCbG2XCm5YKB4KGBCIBLU0umLqI8LBYCqQIQJetMOhZKJDEK5LGDQ77YKxlohP
         9eLsBtUd3q4gMCcbUkuyaXoDbYQIROkn5W+RY0LvH/u8PFZs4BFEjL+vwL2PgOeLTd9w
         po9AtB/4v81Fq5nFbbPPrJdHuX2N55j9b1lEGWAkz33GTU3SeI9o9i0uQ9Xr9m6TCGCS
         LBbClMzmKs+9rDilM71zU6CRtWuAlx9lMSJGe5eeRdZkJUM1yBZ2on5NTTGD0kEnblfc
         uUk2TN9+gPneVJD1MKBko3lDnRj1a9b1ewSVI8mut/Um08YeKbWjkyiKgq3R8HEXt2oF
         3G6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517786; x=1799122586; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9uv/cmKipQiY8s7iuqw1Ikft8nD5NST/kXteZe2swI=;
        b=Cd0BmITk5RKZNyams2cRPjMcKNXBPZhZu+dJ5GkF7Oa5sbIKd5rBiViE+E4AHcVb4r
         yYnjj4lsWD2W/FmFsfey4nW6hLTRhm/sw+TLpcUCf129SOlsxG+c7wxxUQ7/Xemn37ML
         XPP9I+9zvLmQo9KOpPJw6uz8h9OK6koGCwvMh1P2olTtJCSvIVziMdc1Rqc+/v4jkPeh
         cYYNYil6ko8KwZf/b6udPha8TEU8jSVMf+XGLEqt+NDUA0pmykY45Q1KYsXZXi/GTYAV
         uAr4eidD2b+009qovQcRjvXJA8C/G7aSYeWbVAoLvGERODRZ0OVPYFcc4eGdecEpiZXb
         sbUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517786; x=1799122586;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J9uv/cmKipQiY8s7iuqw1Ikft8nD5NST/kXteZe2swI=;
        b=Y7763hG1B/PCDdljWR4CzHoCStUqGwbiPhVUD5fvgDbAsIxYiiBsBYAW1I/DkIKndp
         YFjlEilEExGD4Ju08ySwy+YmlmnUMH1deusC93+TKt+nJWmjLxBtny8BejDDcnK9aWuq
         hN7JZ7vgrYH0Y1uW0ake8sU3POk2QjjdmaZP6j1jN58CjWttCaWpzi8zEZZc7G1hl6uQ
         5xBIXsHm7ql30r1+04chvApUEiKzeeBNMQA4MklFKLKN3GWnSDqDAPu5oOY2dyvk2IvO
         crdQwna49335ZqxYqxja/v4hOUQmSRf5+S08au5nvmfQyDNnqQNaZ7TsG3XwjbZhrmIG
         I6fA==
X-Forwarded-Encrypted: i=1; AL+hErGYGX6dJJfgLCHvHZClqauHmcLz9jgPdPu4OUrks1/CVa8eUqvb7Mv1XbTEi+4cHnpLsSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uECn1T1U2VSd4YG/Yjl0j/GuJC30dlxSZ40glLBcFsCnzFkyfyS
	3twwLhsXkD2ey3XTtPPbk4rsxdPpuH0gXSBk8kuQ1ouymS30xLtu/qUHwerLh3PArGMDMkKm/VK
	G9H2t8W41tYgMn6l61uq8w5O1L1Y1gm0=
X-Gm-Gg: AZFdTZdDfjUoEFxJNk/1iWyaZ6pHvkF/KfbEtygyo5TcyktycFf5/uj5Blp7bzJvxpu
	P1E+J5NffoD/SBVCxn5PkKjZaMK5h0r+FxLvK2rw0gbUfjZCFIcd3InYdkomGcAfF9PuBqfxSD4
	/JoaD/ETJCooT/7GNE/Wt6V+ffKi9KIUWFeBeopam0cG8ORc1Mi/7ARcP3P91cjZMNDvI0dsGcK
	EvJKSgddx1pgv/yTEJWAfO4IRBca0rTjqAAFtDh9YdKiGwg1klacYfUJJroAX+YdVI2CgmWqjvV
	15nnw9V2BqbhPERHrk4BrS4Jlibf/PFzup87U86wTEhfKvuthEF/KNsLig6OPukMh6rLfyN3wHL
	u6S277wpvdiAvecOIRJwXt0HQiHCEcmASd0IvEphuMMMVydSbOr2PQ9IhYNs=
X-Received: by 2002:a05:6402:1f06:b0:6d6:bf01:e293 with SMTP id
 4fb4d7f45d1cf-6d6bf01e600mr6085366a12.37.1798517785806; Mon, 28 Dec 2026
 20:16:25 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223212209.39051-1-juanagusnicco@gmail.com>
 <willemb.3230431235903@google.com> <CACQ4AcjkT+QFBUWa9Ue0C+ek-n+F-OQjz+HnqNxcF4hYuG2sdQ@mail.gmail.com>
 <willemb.2ff2257b5b6f8@google.com>
In-Reply-To: <willemb.2ff2257b5b6f8@google.com>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Mon, 28 Dec 2026 23:16:14 -0500
X-Gm-Features: Aa3M54pF0x0i1VWDujSRkRTvn52u45UQsFPHK5wSYHoF76f6HlfDWM_GpGpPOHo
Message-ID: <CACQ4Acg=Hc51VHeqMJtY49mVMVs8HKKU6QzohjBduMuJJfW2QQ@mail.gmail.com>
Subject: Re: [PATCH net] net: drop wrong family routes to fix 43 type
 confusions in 14 subsystems
To: Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Alexei Starovoitov <ast@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Aaron Conole <aconole@ovn.org>, Eelco Chaudron <echaudron@ovn.org>, 
	Ilya Maximets <i.maximets@ovn.org>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	Simon Horman <horms@kernel.org>, Phil Sutter <phil@nwl.cc>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	bridge@lists.linux.dev, bpf@vger.kernel.org, dev@openvswitch.org, 
	Sabrina Dubroca <sd@queasysnail.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Steffen Klassert <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>
Content-Type: text/plain; charset="UTF-8"

Willem de Bruijn wrote:
>
> Juan Agustin Niccolini wrote:
> > Willem de Bruijn wrote:
> > >
> > > Juan Agustin Niccolini wrote:
> > > > A packet can carry a route of the other IP family, because code that sets
> > > > the packet's type does not drop the route it already has.
> > > >
> > > > 14 subsystems are affected by this bug: IPv4/IPv6, UDP, VRF, tc, BPF/XDP,
> > > > HSR/PRP, MACsec, batman-adv, rmnet, netfilter, Open vSwitch, bridge, IPsec,
> > > > and ovpn.
> > > >
> > > > I found 43 type confusions causing 41 KASAN reports, a KMSAN report and a
> > > > kernel BUG [1]. An unprivileged user can reach 36 of them through a
> > > > user namespace. There are both reads and writes.
> > > >
> > > > Fix this by dropping a route whose family does not match the packet's
> > > > type. Do it once for every received packet, in __netif_receive_skb_core(),
> > > > and wherever the type changes on a path that can send the packet without
> > > > going through there.
> > > >
> > > > Link: https://github.com/agusnicco/very-confused [1]
> > > > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > >
> > > This combines a lot of code in a single fix.
> > >
> > > Can it be split up, a patch per root cause.
> > >
> > > > Cc: stable@vger.kernel.org
> > > > Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
> > >
> > > > @@ -6299,6 +6300,9 @@ another_round:
> > > >
> > > >       __this_cpu_inc(softnet_data.processed);
> > > >
> > > > +     /* A device may have changed the type of a packet that has a route */
> > > > +     skb_dst_drop_wrong_family(skb);
> > > > +
> > > >       if (static_branch_unlikely(&generic_xdp_needed_key)) {
> > > >               int ret2;
> > > >
> > >
> > > This patch introduces checks in the hot path. It is preferable to detect
> > > and address issues at the root. I think the patch includes a few of those
> > > already, such as in OVS.
> >
> > I don't think the same mistake in 14 different subsystems has 14
> > different root causes. The root cause fits in one sentence, it is in
> > the commit message. It looks like one flaw with no clean fix to me.
>
> There are a discrete number of causes of a previously correct
> skb_dst becoming stale
>
> - tunnel devices that decap but fail to drop the cached route
> - TC actions that rewrite
> - BPF programs that do the same
>

I think that works. I will go with something like this on v2. I am
thinking of a 3-5 patch series covering everything.

> These should drop the cached dst. The skb->protocol no longer
> matching is a strong hint.
>
> The exact number and locations of these possible spots is indeed
> hard to establish.
>
> But we try very hard to avoid adding tests in the main hot path
> like __netif_receive_skb_core, adding cost to every packet, for
> such extremely rare edge cases.
>
> One option may be to keep such a test, but on if CONFIG_DEBUG_NET.
> For instance in a DEBUG_NET_WARN_ON_ONCE.
>
> Or instead where these structs are being cast, e.g.,
>
>     #ifdef CONFIG_DEBUG_NET
>     #define dst_rtable(_ptr) ({                        \
>         const struct dst_entry *__d = (_ptr);                \
>         DEBUG_NET_WARN_ON_ONCE(!IS_ERR_OR_NULL(__d) &&            \
>                        __d->ops->family != AF_INET);        \
>         container_of_const(_ptr, struct rtable, dst);            \
>     })
>     #else
>     #define dst_rtable(_ptr) container_of_const(_ptr, struct rtable, dst)
>     #endif

I had not thought of that. syzbot may be good at hitting these edge
cases and flagging them.

>
> > Also, is the code diff really that big? It adds a new function and
> > puts it in a bunch of places. It does touch a hot path but it is only
> > 4 extra instructions on the common case, and I tested L1 or L2 cache
> > hit rate to be 99.9%. It is not the most elegant, that's for sure.
>
> It's less the size than the precedence of adding a branch to the hot
> path for a rare edge case. That is death by a thousand cuts. We've been
> here before and usually can find a way to avoid it.
>

That makes sense. I can see how adding small checks can add up.

> > A serious option I have been thinking of is to add some quick and
> > dirty padding to rtable so it is the same size of rt6_info. This would
> > reduce the impact of most of these into a crash at most. I have been
> > finding these type confusions all around.
>
> Interesting. Yes everything I wrote above is only _detection_.
>
> > > Additionally, the current checks only detect type confusion when the L3
> > > protocol switches between IPv4 and IPv6, which is a subset of the class
> > > of bugs of stale routes.
> >
> > True
> >
> > Let me know your thoughts.
>
>

Thanks a lot for the feedback
