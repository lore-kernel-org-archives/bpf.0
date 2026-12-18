Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633503;
	b=12ND8TZluygsKRY7xd3AHha62+wJZ7iAisCGYrFigkfxMDlyB6gUrOJy5AlvuFECWXwM
	 dV6/xG3WDj47CbJE2MLAp9ypMWRDNr6YcXDrjpaxLdPtfPpWsR/OqKZJAU4N4+FbPRZXr
	 YoJgDJ7v6thJPYExqhDI/eZ7p872cPNpkYH8jHazvP8zsLmJaiOUqr7zcIKre53BQJoX6
	 fwIL+lL5m2C9cfInz51U8hBusmVKsvRweXKtJ955/r1arF35OiVWA7/EMSyN/NORO5D8y
	 FLYZmztHIyDsDsCPWDLimoFUtQLBhBq3OlyKBdYQ9uG+9rM9L04bIqzqSMwo/r3qbUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
	b=mZOZChcqjCkOz7FEhcv5t/OItXF8aseBuQmzJI6p9LChGdwHMMyLKsHxZXVRycTDTbd7
	 QKAX9yul+58uIrsjGAjrD/2f5XoT0dCAgw9l3MFZ8HTNTsMQKzM0tbsKcvzEocCklOm3x
	 BKZp7UX9EIsFjXuLnTqS7PHtFbJ3+xc2/xqT3qwau2nKKhNxHCFa5rBHCwM3PvbybGOYu
	 4lNmZxGWlGwekU/4PitERFp6e1lyUrtzr2ZHmshLFqFG3SLiJRYp0v1YwCHJ+LPv539QC
	 Odo+Oan+ssgEGwl7eB8xCBkwYkfWRpoY013+Jsv3gkb/0uA/vpoSwqTp7oqpqfFE4+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pa8SS1e7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A773606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 22:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A773606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pa8SS1e7
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5235be7be9so351269566b.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 14:38:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797633501; cv=none;
        d=google.com; s=arc-20260327;
        b=dBOLcgM7MqkzolpcVUAkt++LUCeX8DaFnALsebE/ldsp5/at+P/jZtrAU0RX/lrXPw
         z+18cxiiMl5BHWTYmcb3Cpk0hLyBTgOoPgEqok6v3rcz5UaVJnrogO3hJ+Gbp6weAqf/
         2rJSL0HOT6bLKugAr5wWw5OtDwtpwdXVhNFr2gktpJaGP998CRdFRd2IMRelhebpc/wn
         ed2WorwGBe8HJpdwuZMfHi5HILrIeb2tf6IBTTldP/x65cBWWYaF6kGHPUcAhCtrnRp4
         oJeJVgxLWGDcGV3gOm1zdGl7ESzKHA8yvsNlJaVHCZX8nF1GKRuo1m4+WanZWtjkV+/R
         7z5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
        fh=wiVEB2XnCtPraVvZgdn+ox0bOu3IYmSqy16nwUDwDO0=;
        b=rDYIeODuWZJBUxO7rh2Yb3jmWCn0KlSlg7gYyqi7tnn2NEZSUcYrSmdAHTJIdd98mM
         RNgPTaLZrq4V64hy4kmStz6QxBAgzBxRCn6nwaRZaLWj30Z8791i6BARUKo6f3Bd8jHe
         RD5CgubdY6vnr4PogXUVMg2LDd8d5NhP2KwKlhla/XpnwUmnV8SVkihRJt5X8BTTZUpa
         yV+eJe5vIC/r6X91N5TuwSXq68lU7CD+FdNEKv3nJIh5D3PM/2qovt4lHvmtYpwY3myB
         EnoF9PsTIUHgjmJ2RPGto/jTbSzMi6+QL2Tq/CquTobhCwSXa3pT6hN3ZwLWXgnGI+Ms
         dEwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797633501; x=1798238301; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
        b=Pa8SS1e7uvD2ZFac92pH7zPa49NpH/PkiZihOmavz5zMKptgIIKG4C2vzxCpnw3Tdn
         lNxR4htRCktS5ow8AXf/lceoZLGvpgQBxnUA1RNxXalk20l0/egmYwuswmcee34/rmNk
         Ujk3jPSEMZvl0J53f1Cpx0hFfgit/JXwxmhaZBo0EolHYKui901zquAzIUj7ZKtDhjgv
         y/EoP0+yP+g2njObTX23lK6u+iyuD5BOWLcAxe521uLH6WAS1t4MHObu711apRYznQKR
         lG0kjiwQUk5N0WbWi4WzMnyfifFzQDVPAvidrD74V1IGCZV0qGivrpx6Sq4vObjcUjkm
         LLbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633501; x=1798238301;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
        b=aWKLnCm6hgrz06S/g9CwGvk75+kn1niyWVq/OVfQ5T8XxcF71emWwGzxuJYpV617zF
         Qhc4ogMX6oP5xnDfBu/1ymR5r3K8E7inxCA3IDTbn1ZO95iK8vuL9uu1R9y+zii7wbuv
         wjRtHlpba5l06xhipk34SqnP9zo78p7TMbp7xeNSzSA85euG6ARonWVwJYq7xPMkW7gr
         Rf0EJmtw80bnXf8ImZHLvZZSsvyor3duuJwT66Vv2sce/9/gDJWKpLVQxs1NuG1BHq3x
         WrjaPJulSizaHifL56idxENhg2+LCHF/brjP83Vc3sTwPxwHu9GMHn1L1ltJqmfELjpj
         PgOw==
X-Forwarded-Encrypted: i=1; AL+hErFd5PAn3cewsTL3lHrTvy3KSeeSwiRLOWHvnE0xAEgvTo0+TnK6UtOb1V8dwNNePAaIR+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZZjDLtKIPXFYg5+VvfNjHJAkq2BXO0sfF6FTmR9WnmqeLoq4E
	rFmqIDueR9X8961PX/foaA7xnpKWcUhcQkcdFE42oCfc8uPlmYqHdgs7kA8+nXw+1nsncfMu2SA
	4D3eLAYzwndYkTKzyv9t0UnAff/fVi2MVSDlkXfgj
X-Gm-Gg: AZFdTZf1uEA7GMTXjkZ4Ssp1F6tsHcknZwHxs6FWH34v0AtmRvQb+D+MsRTdqchDJEV
	yJKS0Ah8Vr7b4lVl0iBx0RLHWP8dmEAV5+iUkrd3JY2tlCAg/sBkxv8LgqPQRMMlF8+4qhucg9S
	53PHPMAO6LFd2kMFIZ4Q+JR8pp21HTtbkwq3YUG01ql0iK70uCYSzARR5Ua/HwKdqcKb97QpJIT
	ekqBddsTRATZxe33zKFaAw84+l+tN3tqFzSXVVdcx+i1r9RBXAzBG7VYR/T9hYSFpyRa/slrk76
	1zrZsTguv6ozqJx/dIXCDmvS7OjNEf9kPUjQdb90ck7kcdiq2W92XLe4LTM5Hhc29CLPDXURlRO
	sNTPQtEFFI8pe7gTsABkNX4AZYeiS31xFeSlB0hVLccmgABW+dQB00APnU+yxtloO4ipuJWvDpy
	dH5Kv/mpBwnYMs
X-Received: by 2002:a17:907:2d87:b0:c52:bd88:642d with SMTP id
 a640c23a62f3a-c56bfb6d85fmr291381666b.22.1797633500459; Fri, 18 Dec 2026
 14:38:20 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-17-gsmecher@t0.technology> <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
 <2ec54eb0-c01f-4ee9-810e-99cd4ee3eb4d@t0.technology>
In-Reply-To: <2ec54eb0-c01f-4ee9-810e-99cd4ee3eb4d@t0.technology>
From: Joshua Washington <joshwash@google.com>
Date: Fri, 18 Dec 2026 14:38:08 -0800
X-Gm-Features: Aa3M54p6g9ZKUF1CdR8Q0ygWBUIW7eA_H8ATJyLv1tuP87dJonVE7QMAqatzpyE
Message-ID: <CALuQH+XfxgszxL6DtGekQtCace0cs=HamAEKLo4TixjxMQoETg@mail.gmail.com>
Subject: Re: [PATCH net v3 6/9] gve: free the frame copy when XSK zero-copy
 XDP_TX fails
To: Graeme Smecher <gsmecher@t0.technology>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	Harshitha Ramamurthy <hramamurthy@google.com>, Gerhard Engleder <gerhard@engleder-embedded.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Dima Ruinskiy <dima.ruinskiy@intel.com>, 
	Jacob Keller <jacob.e.keller@intel.com>, Jeroen de Borst <jeroendb@google.com>, 
	Kurt Kanzenbach <kurt@linutronix.de>, Praveen Kaligineedi <pkaligineedi@google.com>, 
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>, MD Danish Anwar <danishanwar@ti.com>, 
	Roger Quadros <rogerq@kernel.org>, Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Ankit Garg <nktgrg@google.com>, Jordan Rhee <jordanrhee@google.com>, 
	Philippe Schenker <philippe.schenker@impulsing.ch>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 1:22=E2=80=AFPM Graeme Smecher <gsmecher@t0.technol=
ogy> wrote:
>
> Hi Joshua,
>
> On 2026-12-18 13:40, Joshua Washington wrote:
> > On Fri, Dec 18, 2026 at 12:30=E2=80=AFPM Graeme Smecher <gsmecher@t0.te=
chnology> wrote:
> >>
> >> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new pa=
ge
> >> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
> >> copy is leaked. Free it.
> >>
> >> Compile-tested only.
> >>
> >> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path =
for AF_XDP zero-copy")
> >> Cc: stable@vger.kernel.org
> >> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> >> ---
> >>   drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
> >>   1 file changed, 4 insertions(+)
> >>
> >> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/ne=
t/ethernet/google/gve/gve_rx_dqo.c
> >> index b4dbfb1ba39b0..d40aa660325ea 100644
> >> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> >> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> >> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, =
struct gve_rx_ring *rx,
> >>          err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
> >>          spin_unlock(&tx->dqo_tx.xdp_lock);
> >>
> >> +       /* With zero-copy, xdpf is a copy: free it */
> >> +       if (unlikely(err) && xdpf->mem_type =3D=3D MEM_TYPE_PAGE_ORDER=
0)
> >
> > I think using the mem type here is a bit fragile. It is mostly
> > coincidence that DQ RDA uses MEM_TYPE_PAGE_POOL in the XDP_TX path
> > when XSK ZC is disabled. I see that using `rx->xsk_pool` directly has
> > its own problems, as pointed out by Sashiko in v1. I have some fixes
> > prepared for those synchronization issues, but for the time being,
> > perhaps a bool (e.g., is_zc) passed to gve_xdp_tx_dqo would be a bit
> > cleaner?
>
> You're right. tsnep already does this, and both gve and icssg should do
> the same. I'll switch over in v4. Are your synchronization fixes coming
> soon (and should I wait for them?)

Yes, the synchronization fixes are coming soon (there are actually two
series of GVE XDP fixes in the works), but you shouldn't wait for
them. Since this is already out for review and is touching some of the
same code, I'm waiting for it to be merged before sending anything up.

-- Josh

>
> best,
> Graeme
