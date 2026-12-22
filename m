Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797902638;
	b=k+9DsNmaDCloqWiiz0fxyrj5pfw7myhIR6Scx9OLUnqMXA9TfQqXwmKwr4pUvtSH7HUB
	 Shur0ISsGjBZ2g0IXUkYnKJxOzN4myuIP/TJKpiNLU3iB9io7OKbdmD8kCqAVyqoWKzTE
	 FD4hbQcjctchQT3vcgFNAPpv/I5lW9jtXf51yuyhQcV0V+0Xc8zt6kTnmRYEYyn6fW52D
	 2JOCleFVoiHezQqYD0wO1aCAO/LOfaO0+VgVRE8TsiL+5GXqcS35wR9G/C5CxwW/7mLT5
	 IfphnYQop40HQniw2ftGtwXZ8tymLvsVz97SBucK9otWdIZSeBpDgEBd4vkdxWmcIYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zVGyiHDEB+Bt5arUnLu+6N3VB3ikFHxOGtXWdzjDib4=;
	b=RXbmTR+TW8Q9RKtVAftDECvJqpizBxkmGJfNe4g/27bU5cnSwq/Zrigt3S3/XzXAt6RL
	 SfuBRwtUXdc2FQGxLVgg3ol6ZlR86ChydGqrW37CfewgqOGamVkWq2LgZNUBxIpLEXLxK
	 co5HC7PItVY/Eej9PfMCgd5btsfB5C/5avmJ6f4I3Ea/b0O5rYhBB3bytI9aKOZAy1zYY
	 i1c27VbT6eEOa7xJvz2oH5x0cNQrmNv7AA+zx99D6/sPgtYnfvgIKEWV6TNCl1ApUYhKa
	 CUo5Tyx9+3ib4QpMZWwzO+qlt6+Hz0U+M55F3jmn2syW9Uvx35pizpGgNHs+YaSHoxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="qRvHAl0/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA757606A333
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 01:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA757606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qRvHAl0/
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5588e01920so115270366b.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 17:23:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797902636; cv=none;
        d=google.com; s=arc-20260327;
        b=CzsSmYG0hrlPLFVaVOItytwDneJFEFwQuxVm1BOKOe2D7ofu4QXND+1Ce8XiZE9SZ6
         xC7EKcytJSyfXKNYfoGsW7ZAV7DE1nBHLQo2+ZOoGwbjyRbxF1Z9VjojhWHg/RNEMeVW
         P9jAIoyzGtUsWrGetELA9THS43DNRNMR56pExfFhCT50SOK6x9DUsS8xw/kgt+Yjfpuk
         Romw487kjJYQvegusH3MTNf4M1/P/Ln5A6qnjm44HPwbRxu5Q7feby1dRn4bo5IisPBB
         bkEed9uOOSLQTikuPvHOWM2XiuC9kSVl/XcTLZr6kIShxsbGOPzyArhb0A8/ELpDhDz3
         1a4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zVGyiHDEB+Bt5arUnLu+6N3VB3ikFHxOGtXWdzjDib4=;
        fh=c1G0Px8KQaYSld7K5tl79ZimuHEOSZE8fghCo11Awzg=;
        b=jwjZ3bvcEkADXl1k8KtvGfA7yaDEXvtOPYxMCYvnfqGzmaVH4z2hgL+ZMltJVmB30w
         ROZpVVwzfujUEQrKr7RSmmdOrz/6DSKUAeKpHlzXO405GIvJxV1+61ByBLn1wBc3nvlE
         1G5JLvNJE+Zju5krnz/xjKBGf0TKS3wzCR1iJNREmwBC3tNGPXuOMVO3nIIFmrsxLX/v
         f+zOQ68LchMK2ci+GUJu+DzPB/g4DI/ggC4WFttFLP2CioHre0ZKDhwS5JSBlsn02gVH
         vewAt9aJC9FNpZZUUEOprDVdfYhnb8bjRUk5BBCKSXDZlRvweAIusvBy5EvLtW4xivCs
         t/QQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797902636; x=1798507436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVGyiHDEB+Bt5arUnLu+6N3VB3ikFHxOGtXWdzjDib4=;
        b=qRvHAl0/NZaqAz8wQun+OLbVD1rAXnr/cPkcPtSqMSZhkRgXfNKq4K4aFhm19PVS1X
         zIdb/UwCQxdHgHeRACQMnTsU5W/J3awBg8GFWEOdD60MsBOhYQo6V720UHPrilnADijK
         VASVGzSKnXrdUEQR2KpIhWCWgNlwzUmhGKD0c3jYCz7vwgWItV8fj3b/dCcuQMRFLKH8
         rNpOq+FBEjms0Pw2U4VPJ6Ulas9tnIXWwoQI6hXnojxeGU4+I12i/EdFxPnU4vh8eH6o
         Hu6c+rvVIaKCco+eZZ3HwlkKW8JGx4tkyrFJvgMg2183/jTmnZDZFY/GKuD1Ny29aoN+
         PQig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902636; x=1798507436;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVGyiHDEB+Bt5arUnLu+6N3VB3ikFHxOGtXWdzjDib4=;
        b=sH8txSL4StjbMFSPrmoky/quR4lGpTJb4Erlr8fmlx+rCM7yoQbHs6PExMeyFiTWN5
         KcQ6SkBWHVxmQ1l3ORORgmg4Q6YRxvGvwJrJWqC9W7M6UwLh2MND5A+k37X51XPJplyY
         TIGuFgMjuOl6C8b2OET7Y+CfCG+xnV4I0jQ2ttzXkUswOcRWj7yZe4EHXsPmu+CJzVeZ
         sbNuZwWqmrX0aLEkwk8EXkAtunYc/itKGH2Ikf//uPUnfJ6W4T19WHf2E6T07QUhFtjt
         g+TWwNIv5J0rZD8oibVviRDWwoZj2AMNDVUQhMPSgPJlFpmBSuRNUF17l/EmxmxJyNhD
         KYCA==
X-Forwarded-Encrypted: i=1; AL+hErFpninbj5kcx7+pflho9ExawBJn61uVlFrgTh9Kfgb6LitIU9xCG4aTow3jJCR0mV1Ly9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZQ1PvSE0DHNwBr3dgz3nmysC7RVxD+x70zIe657ejxNdcQhlU
	Rxw2whrZMOns7oG0ANO2CtKCzQG66j3zXrLJbJqa7ej2vXSlLIVKGJo44QZ/psT+MIitSeOCueJ
	LdKTdCojVrxRdFFxkuNj0ZYhQaUxQV6q8UEKk5YKd
X-Gm-Gg: AZFdTZcsr2KXr6IfyF7q0W7sz9cyy8qyqD6NkvCz06YFHny5GPIwaXgdob1dVsl7rCS
	iPDVZxzqsGRxH/4rP8GK0VVe+1scVVe3XjoJJqki8oRHczfE03PW4r222Jc6V409Kd3wUn0dl+f
	fYOXpUNbxZtjVWs4E/ZgzHp0X9esK0AMlXqnumYpnQ25BvH3yc5SzURCw6WvLMygEbLbsHtRLkX
	CEQiqZL7z4UYC6jIiG+1j1fWIRExVz3E+Oe3/AW7LJbxoB1XPEzhZPMKDPbp3Aaf35Vau6MrPIz
	5U7/CcxXeZlwqRe5DbMrDN7E8hhMkJ/LcqOmVwPKOKph6DrqkqXAYjxz+bfcswTqLw0XhKjxL/Y
	QydXPcY2cdWsnQiUZDtu/omd9G+yxClrOzQ4kLr1MNd1i/i/+3Kb3uBfQIQV29udeMbWQUxaKKG
	aOGacUbnVmpg==
X-Received: by 2002:a17:907:2d92:b0:c55:a2bc:f847 with SMTP id
 a640c23a62f3a-c59ea4957d8mr18378766b.0.1797902635690; Mon, 21 Dec 2026
 17:23:55 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221183927.15351-11-gsmecher@t0.technology> <20261221183927.15351-17-gsmecher@t0.technology>
In-Reply-To: <20261221183927.15351-17-gsmecher@t0.technology>
From: Joshua Washington <joshwash@google.com>
Date: Mon, 21 Dec 2026 17:23:42 -0800
X-Gm-Features: Aa3M54pirvPWRH7HID_bEBq-maXVwpZgVadtepwIkM2CAqY1EFFfSw08_jOaTtM
Message-ID: <CALuQH+XU7o=bt6c1x8q9FmkVRtJaEhmYr-k4wdXkx7RmpbHksQ@mail.gmail.com>
Subject: Re: [PATCH net v4 6/9] gve: free the frame copy when XSK zero-copy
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
	Philippe Schenker <philippe.schenker@impulsing.ch>, 
	Sergey Temerkhanov <sergey.temerkhanov@intel.com>, 
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:39=E2=80=AFAM Graeme Smecher <gsmecher@t0.techno=
logy> wrote:
>
> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
> copy is leaked. Free it.
>
> gve_xdp_tx_dqo() serves both the zero-copy and the copy-mode path, so
> let the callers say which. Use that for the buff freed after a failed
> conversion too, instead of rx->xsk_pool, which is set before NAPI is
> stopped when a pool is enabled.
>
> Compile-tested only.
>
> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for=
 AF_XDP zero-copy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
Reviewed-by: Joshua Washington <joshwash@google.com>

> ---
>  drivers/net/ethernet/google/gve/gve_rx_dqo.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/e=
thernet/google/gve/gve_rx_dqo.c
> index b4dbfb1ba39b0..67d1a8a2d5776 100644
> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> @@ -649,7 +649,7 @@ static int gve_rx_append_frags(struct napi_struct *na=
pi,
>  }
>
>  static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
> -                         struct xdp_buff *xdp)
> +                         struct xdp_buff *xdp, bool is_zc)
>  {
>         struct gve_tx_ring *tx;
>         struct xdp_frame *xdpf;
> @@ -658,7 +658,7 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, stru=
ct gve_rx_ring *rx,
>
>         xdpf =3D xdp_convert_buff_to_frame(xdp);
>         if (unlikely(!xdpf)) {
> -               if (rx->xsk_pool)
> +               if (is_zc)
>                         xsk_buff_free(xdp);
>                 return -ENOSPC;
>         }
> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, str=
uct gve_rx_ring *rx,
>         err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>         spin_unlock(&tx->dqo_tx.xdp_lock);
>
> +       /* With zero-copy, xdpf is a copy: free it */
> +       if (unlikely(err) && is_zc)
> +               xdp_return_frame(xdpf);
> +
>         return err;
>  }
>
> @@ -683,7 +687,7 @@ static void gve_xsk_done_dqo(struct gve_priv *priv, s=
truct gve_rx_ring *rx,
>                 xsk_buff_free(xdp);
>                 break;
>         case XDP_TX:
> -               if (unlikely(gve_xdp_tx_dqo(priv, rx, xdp)))
> +               if (unlikely(gve_xdp_tx_dqo(priv, rx, xdp, true)))
>                         goto err;
>                 break;
>         case XDP_REDIRECT:
> @@ -720,7 +724,7 @@ static void gve_xdp_done_dqo(struct gve_priv *priv, s=
truct gve_rx_ring *rx,
>                 gve_free_buffer(rx, buf_state);
>                 break;
>         case XDP_TX:
> -               err =3D gve_xdp_tx_dqo(priv, rx, xdp);
> +               err =3D gve_xdp_tx_dqo(priv, rx, xdp, false);
>                 if (unlikely(err))
>                         goto err;
>                 gve_reuse_buffer(rx, buf_state);
> --
> 2.47.3
>

Thanks!
