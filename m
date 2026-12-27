Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798402369;
	b=WEpRRG1KvMERiaWhhQo9vuc0cZJ0j+IghdntB2ucp3hM+df/bHcbRm4Tm9myzSRgW1WP
	 01wHIA5EAH3xe/caduXXsQ/CHR1JPTfsH7mDG2PTrw41X6l92E3igj2mc2tJVWMKbqKpf
	 s8sFhReLoH7ZYwWm7NxBbBflymCna1YcfySr6puy8fXetjgef8YGgJts+BJONanG51VTw
	 2rYOTZMDt0Rg1p0A9HaWK+k3nJP/OG/7BmM21J6CNXgk/ORuW7LogkCdf02gbr9T7l/5+
	 m8o76x1CxRNm1EMtBiCPV/R54BYqu3pwsSKsKGCUFMDCxSwrwSwvHzAMqyDvxdf/XhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
	b=1WC4hStWqeBTW9t1nBxkioHLIk1S1xzrGL3idPRbW5t8k29do1gy8I5f/pGwg1j4d4hm
	 3MREmCR/5IpXb/3cgPbBU5Hsa/fF+i0AtNytoV8WkmoBmYRM5a3m995Q6h+vfqnPzESTx
	 Y1DI7O3l63rGLOAEzyAq9FJL7TRNRRzrf+2JL9P/JmOp1/4N4ep3bI6JNVn8OltDzG+Mf
	 tciErzyUKKZfYewl64JfT/w1lmqggwy3Wgjy9KAvzDuUhyjP32knoND70Qx6HuJsrDgCU
	 bZELx4jZX+cbusxRYKpg4Dl4ZlqaRgOf5ZsMGN9V62i4NcJPlmlvY4lYlrriYldrzKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3jCMiSn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563C9606A31A
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 20:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 563C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3jCMiSn
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so1436696a12.0
        for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 12:12:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798402368; cv=none;
        d=google.com; s=arc-20260327;
        b=WWrtVKdKn5yEV/ozjYOJZO1MR1aTMqG3qsn9FzUOa1cO6fMaiCIGVuoWIArkLIY2Cl
         KfQDxlDI7aH5xC0FCpZuCgSS/+vAFyOagXQCrA0EQcaejii7WtTZY7vwXlo7DPxdMmwp
         14SHbZ8YvPW9wbP5bSfyUqTjDLcCMjmCTiuZC/n122DqS9Q7nne5kritSWTNfGx5JxNk
         PCr0883tKI5Ag152uTMc3w9LEJso2VwaWUp8I7AHehY/3oZ0rY80JF5pkzsTUXexnxHO
         U9HYot2HWdlacYJhwrTHPvTx4Kl90QsY4SKeRptOBxtygFNZQb7M/Jf625lkCsGVT/ud
         03vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
        fh=/4mlTDXC2jKsQFJmZATDaH6Adr+YgMDZ2euIsfAFIoU=;
        b=eL6G1GOivCSji3Nl+NSGqfL9mtQ1Fc9k4VndsnJObciExQgRP1WNlcony0AYIymnDw
         L/EPGe5EKAZn6XzV/U4OsKD3vJe3mu/M4dFwph+mTlxKKgjxk1cu1nhZXRoKQQMrAUEy
         q8bgrGc7hvLxp4E6Tq9sHkIzY9sdzG1ph8IrPL1io73W6Kmb9GTtehohwJw3lI7E+oLG
         cOBKGOuKVDxBybNb2AAER2/oxGtOfamBJbXg4zo5UbHl/kUAgcnsD1Rcz3CNzzVL5LdP
         SaJSNP30z3kAX/ICk9t+GCtUc6QINyiKgVwxFVu1IHJ/rN+n0HdlPvbSgadh/zVIQrk9
         Yigg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402368; x=1799007168; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
        b=q3jCMiSnredX+w1x1VXroO0BtnUIL05robUwu8gsFUZc1jiUx3ceGPWvPCA3A8vpqW
         tubDfDVI0Ys4kIy1p3IUdgKnImok5HWV15+1S1WHGFLmjVKMDkasw9vjt+yGiBzAfpx0
         MnPanhs3oedAC48tIZrPClJYOLQzrcHIXNGVC9oGL90zqIdEdHJ0e2fUUEj1YZWEj2c8
         oT6RoS+IsltCGFkiPebmrNjHiQgGXZmygMkFgeGQunlpxYOOxBr0DZi/FZ1PROnRT9Mq
         RG35kYjp27d2ykcW7pR+G0tp8Kjwwbp81zfITsdYxY5ARR+9vpqqJyMXUYt4ATLptfyu
         t/bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402368; x=1799007168;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
        b=m3gWpx9MYUmk9LY4/ln91CSrpxgqiEsVaeRo2WcfuItEt8f55FCvhF6OuPMHlT6Tyn
         hcDtzkajvfo4GEVmXGsYKNUn75oNKxVlyle/LT1MchhaZKMpyjgGIufgP2aOvOSvn584
         s2Hy910IVPTa+YoWVngA0CaCY6qw7WwNamif6+WW8CmMALhsIez52kDK+esHVrWM4WfX
         oSpiw9ZACI6dCpz566RxDbdDD0vahiksVQMNsHusQ0tPnLdnN8QSd/Xz5hcqMYrACHl+
         +z/XjpTB07QsdRO3tZ0EuH/vueH0es8V23tnd78zGu45cu7EUvxSVOdTiWZya1nZ2P+c
         nnRQ==
X-Forwarded-Encrypted: i=1; AL+hErFyormDODz4TNGdJa6p7vJVG3cz2ZhtRQtnCK9HqYcQt9YAyDLvfWVuHGfdVhrScSeyg3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTqVZ4UAXy4ELKV2ha9MhuCn/4QNt1+34epZKnDAqLOxgBKHl3
	ZiBhN1Lx0sbW76yLnYU2WI693u87KgErco0aQ9GRSM+9Z2wR6t8bWTOtc4O15cRP/VUloDUS68Y
	cX0mYnStIXyI4cobEDJB0ZuNzFvoU5wk=
X-Gm-Gg: AZFdTZc25DvnutHLpcVFat/qyIgw1dz9qQ1hzbgf9dK/OhzQQQT3UuEhmCApN/J6yPH
	ZVP/VP9nx8BeiIK5Ghj5+lic98ThE64Tz1uft5toJJVpnIR2+MdMun5ScuwBBxdBcNnuOL0NgX+
	LIZ6hbVkG3s1kfOm2v+jYMDLTuY3q1Ugr4eeVc2WqBEvgVVwrr80DR8Z1gFSf5BXDyIQppddwQ4
	BQdFU8k3P7zR/lR1orqmYS88cQUmmGHTS0lbawLhpCt2JoitB3ernL2/P0seNdIii8JOEZElAmw
	zgJDAAqVzAYCJxyXeTiyO/tFzmVlPpXcEw6RX9yMt+7om43r63TXQr9F50OpHK95VcH6N0/l95+
	CXWbjbTOgtQzPX2HTYbA34fxEVCJuJzf07GUPBmQeRo46RO+QwwbN52eEOGw=
X-Received: by 2002:a05:6402:3646:b0:6bc:ab23:9871 with SMTP id
 4fb4d7f45d1cf-6d2ff9c74bcmr8795877a12.21.1798402367354; Sun, 27 Dec 2026
 12:12:47 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223212209.39051-1-juanagusnicco@gmail.com> <willemb.3230431235903@google.com>
In-Reply-To: <willemb.3230431235903@google.com>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Sun, 27 Dec 2026 15:12:36 -0500
X-Gm-Features: Aa3M54pMzTXijYWHHbTV8IS6j4mbg3npIIoHju7mOsq-uxyZXer-Wy73HmIeYBs
Message-ID: <CACQ4AcjkT+QFBUWa9Ue0C+ek-n+F-OQjz+HnqNxcF4hYuG2sdQ@mail.gmail.com>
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
> > A packet can carry a route of the other IP family, because code that sets
> > the packet's type does not drop the route it already has.
> >
> > 14 subsystems are affected by this bug: IPv4/IPv6, UDP, VRF, tc, BPF/XDP,
> > HSR/PRP, MACsec, batman-adv, rmnet, netfilter, Open vSwitch, bridge, IPsec,
> > and ovpn.
> >
> > I found 43 type confusions causing 41 KASAN reports, a KMSAN report and a
> > kernel BUG [1]. An unprivileged user can reach 36 of them through a
> > user namespace. There are both reads and writes.
> >
> > Fix this by dropping a route whose family does not match the packet's
> > type. Do it once for every received packet, in __netif_receive_skb_core(),
> > and wherever the type changes on a path that can send the packet without
> > going through there.
> >
> > Link: https://github.com/agusnicco/very-confused [1]
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
>
> This combines a lot of code in a single fix.
>
> Can it be split up, a patch per root cause.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
>
> > @@ -6299,6 +6300,9 @@ another_round:
> >
> >       __this_cpu_inc(softnet_data.processed);
> >
> > +     /* A device may have changed the type of a packet that has a route */
> > +     skb_dst_drop_wrong_family(skb);
> > +
> >       if (static_branch_unlikely(&generic_xdp_needed_key)) {
> >               int ret2;
> >
>
> This patch introduces checks in the hot path. It is preferable to detect
> and address issues at the root. I think the patch includes a few of those
> already, such as in OVS.

I don't think the same mistake in 14 different subsystems has 14
different root causes. The root cause fits in one sentence, it is in
the commit message. It looks like one flaw with no clean fix to me.

Also, is the code diff really that big? It adds a new function and
puts it in a bunch of places. It does touch a hot path but it is only
4 extra instructions on the common case, and I tested L1 or L2 cache
hit rate to be 99.9%. It is not the most elegant, that's for sure.

A serious option I have been thinking of is to add some quick and
dirty padding to rtable so it is the same size of rt6_info. This would
reduce the impact of most of these into a crash at most. I have been
finding these type confusions all around.

> Additionally, the current checks only detect type confusion when the L3
> protocol switches between IPv4 and IPv6, which is a subset of the class
> of bugs of stale routes.

True

Let me know your thoughts.
