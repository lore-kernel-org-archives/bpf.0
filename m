Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796418482;
	b=RXDPOdZFBaeIjb3RmhGWbiMiNmuXQqri0/J4wdL5t1IgCUvEEBegrIJ+6tSNXS9jdaiR
	 ag4M8rZMGICIlb6aNsdtO+b0FHX3FK3s0VJkY6kM3ze0XYnrwhgloeMEkZvzeybRdHqwf
	 GXxQwrPed4sLi8vXl1ihRcrIq/Q4oOG8cjI3oOUMIru92qyNp0I+Yysy2HDPOmzDLhYgi
	 WyD5SEUhFp95AXg3ColTG+aFxqEsVbE9c80Z01kk8ymxmFVKoPvhV6q5yuDIETKBpdHcq
	 zIsmBEgSZsqjMyTHQtxN7lBls1rYjmyTb3y3nQgDLDHhV2l1ANjVaSGkDbLONgmt4dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OwIT184E3WOy/Hz5+Oq4cl1pFHUf8846o+6gV841ygU=;
	b=jjR4bv8JZ2YEcCv6GsSrTz+t9nBLq/dCF4wYi5sUGjwIb7rwAIrlztX6KBscpFR4cJDD
	 zvrYxK5QqGfNNUYdYuiAwNLSnPEZxAy2JtmKvw9M5WKPEtHnFtdSN1VH0QJ6jWmu5Cvzd
	 EbvRJhwCVf9GUGy0sh0d4zpeDsJqQ0gO0nLnZfldqq5EZdDyhCRwhCfuyqT9RgLXwucrE
	 ySeYQfpr4aToGLSYRH0CcO3NH+JJmBkREHkfMR62hI3UHzQg+7MDbyv2Hhf3cw8IM3uBO
	 NiNuHAEFgM5rU2nCmepNq/wtzI6gWn/Hd+f+EdiQthiJmv4PwZwcYpmG0oG+3b6Z6sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SG1v8QUM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF38606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 21:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF38606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SG1v8QUM
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so521a12.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 13:08:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796418480; cv=none;
        d=google.com; s=arc-20260327;
        b=oCXWYzMg0CJgM1rRbarDiX3ot2E4fZmCWoiUKLbC7blVsRPg9AojLB2Yrldd2hf6DV
         /ksUqqjt9Cz6akeaR6FYDyPd8VC5G25dnAGYszX6ggPnQVqmFa7i4jXvi1AX+qCKv3Fn
         Q5Kri2T9ELcDYNYsAOJfCK0gMPqcFrOZ6S5VsKZRsURSGbjo+kSlO8Hfly4ofJZ7M0hP
         sJ+8NzxuvligSfYBMAVCUtZ2OgmlXA13hictVaym7hO7mizz8dmXc9l9o0CnZRebhRvd
         bop2EC7BqLmUYe71XXYZv1PJTWPzGySBCUJMSXOFi3ZgOeWQ/OxoHIB+a4eHYh3XT7Ry
         DGeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OwIT184E3WOy/Hz5+Oq4cl1pFHUf8846o+6gV841ygU=;
        fh=fDrpvLgyHAXEJGBKIsTGYFfC+QeR807IOPkUhmG+Uzg=;
        b=ExVm8zgYyp75XVLfsNOvRPiv1vdoVJ7tu9IExzEjqRTJg3fh7x0q4/KoBld9MohaK/
         LTi3OKc0DQkGaJVD0r+eW+RJ2LCBu2HKMQ+z882Muc8/TnUqHD8JLrOHvsV2JxxxETI5
         mwDCNpFhgcH12dR+YPLpX8Iq0EScpm1GPPcdpRDn4VtFMfzOo8i84snL035+aYhhrsrL
         1bcZlEZVhg+wP8ZrM4Gjyb6O1r2K7grRT3WT4qfLarbCEI2/vrg/mdfCpKTSHSZF3BiR
         apZjHa92z7XY5xizr5HODBQvqGyeYjcR7ZCDT2xPEo2OZu81pvPnujTp15C0hWM33ui0
         rHZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796418480; x=1797023280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OwIT184E3WOy/Hz5+Oq4cl1pFHUf8846o+6gV841ygU=;
        b=SG1v8QUMeZrf10dLfrBmU7vHyb7e6bUDtxzmjbkbQrJpwi02WFqcarLLagAF5AK3hS
         /qnKtGNe76zBUw2q3IhXzfqei5hMJgn3S6tlQgO4TyEHADHBuXCZh1+ujItPT7Lu2oXH
         oIEOGYbBLptju7StBJ6K81TfTxs+CB23PCUgLm6MIshL3RVMuVqd0Tr9M8zhE8mnFAXw
         cqYXF0sh4gxW7JtqONp4BTcoI0dgvfV4IBxD4cR6m5fvvd0vGb5wc8hZLCqDuaO1Jipv
         RJK3nV1e9jcWxfnPC7k2rdh+Rfx+aORqbwVDKkHGB9f7aKykjNYX0P8s5ZFk2XF9wmDM
         M0/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418480; x=1797023280;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OwIT184E3WOy/Hz5+Oq4cl1pFHUf8846o+6gV841ygU=;
        b=Yua332B+PGVlj8cESmTQfj6lsRVSBIIdnp42tv7X9gZ8ypiw2QtajsYgN91RmYCPs6
         8tuavjrBK6xYb5CX0aFqqLRVm4O4Mp0kyXJ78H8QoX3qQRzSiVpqiSth2JynEY+4OCzJ
         k+UaAfKvKltpOXXG9ezbyYSduKhxEkGHLH+XAPPppS2f95xwKmbdpYYv7vb2yvgt80eF
         faPNVdbBJYEwo49Pg5axUAoSQ/p/+Eg4DIKwGq0VaAYXhRMV8/RCVRtHSatLYB1m3pbI
         CSTFPEp0jgkhjEu0o/P/RwsQiWsuvK60QzkyYWe5S0eN3juhCf6i2BSr/u2ofdlIpveD
         DqTA==
X-Forwarded-Encrypted: i=1; AL+hErGzmv48r0d+4yz9v1Sdlt+sKwenX8a5Y4KMyKjWFdW6cF4KbkeFA6sPN/o06IO96MOD+uU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1E7P6BqeStIgsnJEsIvuGje406A6JcirQgeu4Ty6fLNwflqfg
	u4mkZDXJTaFk2mZN9tcAMO8TZcSUZS9E4IPBW3udz+V7cCIL/cJB5Wb+8jMK0GRq4r8c6f1/BLh
	a275iL5UjNRrFtNB01IgJuQLCF3+vN0GuY05SM+5U
X-Gm-Gg: AZFdTZdYyHdsjPIyPL0r2laiEk8G7DcrvQYhVUUlvmoAHzXxz1eEGsLtugnty9jZkVS
	ec7MVU4k8FZKE/PiiUk0RbnoxNCzOO+LzeMtTAyKDTEeTSbHY6lWtjEORxsPJWYOeEJxD/XAE/W
	+Zi4b+pnDyQOhyKwF6iYija+cPAB0msqE0BKldfRdnTYuykLmqG1xaXe4Q0HTjJWa3cD/f5Lsw1
	j7Wtior/yxIsE5JaIN3ycp+HB7KwnBQ7RPH9CU8VbUWyoGiN2LsET3AC7m5w1zvFbOMq2xm3lrK
	VJxvqrQ7tP4QFbTRpTEQf6TRG2TWfEK0DPz1sgKrOGGEOANOtC7I0FwQhkDNKUvA9ZmpZ0WOMlL
	R1FOKR3Mdogudb/AObfwIQwGw+MsUjK40P8AS4A==
X-Received: by 2002:a05:6402:4593:b0:6bc:c263:6c30 with SMTP id
 4fb4d7f45d1cf-6bcd85e0e61mr16843a12.30.1796418479984; Fri, 04 Dec 2026
 13:07:59 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <808e0a7c2cbb252654d1d55368858b774cf48853.1796329894.git.tavip@google.com>
 <CAHS8izPSM_EZhCXePdDMcgMck_0+_Pt1HcjDykrUGERYhdueCg@mail.gmail.com>
In-Reply-To: <CAHS8izPSM_EZhCXePdDMcgMck_0+_Pt1HcjDykrUGERYhdueCg@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 13:07:46 -0800
X-Gm-Features: Aa3M54pUTCHm7NTHgUaLsY6aueChMZN28pfbv2eDPNO52qPxZpANFh0wU3oAYkA
Message-ID: <CAGWr4cQ1MTyULfZPiT1stqa9kYKERkZfkvCbO_p-PjiQj6Ux8A@mail.gmail.com>
Subject: Re: [PATCH net 02/10] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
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

On Fri, Dec 4, 2026 at 10:32=E2=80=AFAM Mina Almasry <almasrymina@google.co=
m> wrote:
>
> On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com=
> wrote:
> >
> > Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
> > fragmentless head sk_buff on napi->skb whenever incoming fragments merg=
e
> > into an existing GRO flow. When an unreadable or page_pool-backed skb i=
s
> > cached and later reused for a normal readable packet (for instance acro=
ss
> > queue reconfiguration or shared NAPI instances), leaving skb->unreadabl=
e
> > and skb->pp_recycle set on napi->skb leaks stale state onto subsequent
> > packets, corrupting readability checks and causing skb_gro_receive() to
> > refuse GRO merges due to mismatched pp_recycle state.
> >
> > Reset skb->unreadable and skb->pp_recycle in napi_reuse_skb().
> >
> > This issue was found by code inspection while developing per-socket
> > devmem RX and reproduced and verified with the accompanying net_test
> > KUnit tests.
> >
> > Fixes: 6a5bcd84e886 ("page_pool: Allow drivers to hint on SKB recycling=
")
> > Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> > Assisted-by: LLM
> > Signed-off-by: Octavian Purdila <tavip@google.com>
> > ---
> >  net/core/gro.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/net/core/gro.c b/net/core/gro.c
> > index fb730017fd3ba..c1d07bca1b4eb 100644
> > --- a/net/core/gro.c
> > +++ b/net/core/gro.c
> > @@ -697,6 +697,8 @@ static void napi_reuse_skb(struct napi_struct *napi=
, struct sk_buff *skb)
> >
> >         skb->encapsulation =3D 0;
> >         skb->ip_summed =3D CHECKSUM_NONE;
> > +       skb->unreadable =3D 0;
> > +       skb->pp_recycle =3D 0;
> >
>
> LGTM for napi_reuse_skb() =E2=80=94 definitely needed (e.g. gve_rx_dqo ca=
n reuse
> napi_get_frags() on copy-on-demand without marking pp_recycle).
>

Thanks for the reviews Mina!

> Side note while we're in gro.c: AFAICT skb_gro_receive() (and
> gro_list_prepare()) only checks p->pp_recycle !=3D skb->pp_recycle and
> doesn't check skb_frags_readable(p) !=3D skb_frags_readable(skb). If a
> shared NAPI or driver ever puts readable pp_recycle=3D1 and unreadable
> pp_recycle=3D1 segments of the same flow through GRO, they could still ge=
t
> merged into a mixed-readability skb/frag_list (which also matters for
> patch 5). Probably worth a separate check in skb_gro_receive() too.
>

Good catch, this seems indeed possible and a check seems reasonable to
me. I'll follow up with a patch for v2.



> Reviewed-by: Mina Almasry <almasrymina@google.com>
>
> --
> Thanks,
> Mina
