Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797626461;
	b=H7lKKQ1kDa9aKEPSG5nUTq4duZk+KFoyMnG0dLD+Rvzgx0AtHU+W/lMKThP7rZGtfMy3
	 xda9ZN6EQai+KzfJSzESAgRGgAPY9c7nk87uHmR/WFMWAyG4KXqM3sLhM/zTp4FxmMzSf
	 0TTSG/pRd5QNAj2pyhoiXjF/m3maFWJ2zUJUziQAGFm04nJI3os3CUmmXD29smdSFDDIk
	 L3c7deo+jaA2ixc3VifE33ozOEdazM8acFo80aily6cPIV+cRvBiz5pRnaEUh90V0Dnog
	 DXr/zMb+ub/Iwlq8B/bas5iyKNVUnxz18SfnV90Gthu/hE/RCPIwJp0UnzsdipwJVxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
	b=L0SY0gnR/tIscDg/JXaKStz7mggOEpTn/tD86g3Xz/psc5rfUronOy2kOc2EBpu1imCQ
	 206YZflEghv90lRrLfcG5my/67XDA1+LYZsEcE6xKWrurCMdHHQSu/P0IGemSOclD2v8T
	 WLN+NS9BTtisMuOERAvFKMrjHaYA44L/4/eI2WLvPIYWFktzuTrlmJxRHtMkio4ySygci
	 B3yQpvW2QCOyh5gcsioM2TrPCWEEr7sVA7PDxFdyvUkF/FlfuesWKdObwAwDPxHCeTXat
	 BHoWFJGj/6pUVIutQXuqYJ0fqO3y95kckagrDm+u34kevFBaPTuTz0Cvl974OFX5A5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Uo1XUqp/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD82606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DD82606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Uo1XUqp/
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55995a9ca3so329197966b.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:41:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797626459; cv=none;
        d=google.com; s=arc-20260327;
        b=XuQNa2DvJODWTn3PoZLDRgaxDW9gt3sIF9HgB1bIs2X6WzFLYIErQVf5yumjs+GjlH
         0uyNdaqPBFvykU1MsCTKzo0M2/Atq5HfhiLtZvUjg1C36tbjyIfhR3E7R8RCKLlJt+l1
         Cn2TVJ/KSNsoFfqeNZ1+6Ng4FPenMUw0q1+Zr+tR8EGTFjuSzXWXfRt59YHtaOs/Lkrd
         Qg9kzpNHxq/oE7XBIn6j93H2LfZxRKeZ1W8VhVLDLdtp344q3gvLHIqIQE1UmJiah9Oq
         2T1+7xej/Pmw5oXBF4HuI+N8CGyvmeWn9LzA9wvepqmJ7hx4EVRnn1k6WCKjM3Z/Lhal
         YBJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
        fh=1lJju/y6S0qXT3wGkxmQcNDlltl7UByBiKLYVIwQ5iY=;
        b=pVPPFufWLZq5UIjmZ9PE1DXl+4r9ixVgccvyD9CyE0qS8+PvFtRIFdhgEyQJde6yro
         hK+vq2wuX9QGmbF+mYDNXI1KkfG2KlQcl23XBp7XVM3WcBY3uykeEPN6a/n6Ovpsoqxw
         v1ACdMPz4iE0LT9dHcIwX6HvjMKM9EAxIF7VSMOeU/v8xaAVCZUC2WSe7gZw4orOVjM4
         ECQcNoxnlI8/qUrSSc62kFwzZCWJ0eQqFMS/Ex9F8DOcSnv/FVWzY/5thhx8fvFoiZPl
         NxSiIo+0Sun3a8tVTW0Z/Mkk+Vvv9qDHZyMnGLABZucFcmBgE+xdF2L0dlPxGa8/8F8N
         Bk0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797626459; x=1798231259; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
        b=Uo1XUqp/fVjZFkX6B8khEqtMGRJ+DNfB/BdNVrbezavM+aP+QOz5n8JEpwXxVY4c5P
         1Q5errrJgkx1UScOvSmDDp3wmaeU8WUvIuJMqiOMSBgrvS6vZmYJjcSkoe/1vchPlnL+
         T/Q5i/QbQ6mq1D5jomj+e91rpg0AgBWajmibt6jj96XtkSN46htHmeUlH0bhexLsA62t
         A6aEZI88SsR4p5WsL2s2w1lMMsWKKPR+bPVXKaziQnwC5+4xXlCCswb9Wr7fINOsg7Sv
         AOqDFsb5EZIEFkvKPo3O4WLfdPZ79IETbmwuCFFaC0rxfCcEKjs75m6QEGck8MsJqE6N
         jPEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626459; x=1798231259;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
        b=0yCsCkJGukTkgEA4Q+W73vyfLx3OS5Ppyqyl46PYpYZU89jMYq/sWHmRtlnn0r1uW6
         qt8crK1JPfxK3aYy20mOX1uYezh1IzSQhS1gKhkFtTXjgFgSFyXToe3HCIBAE7hFtJhf
         LNRwqiK8S/oayqYFtyKYibsQy2b0d5rA/sKD16/pZUMiENGPR8DcSA/qWFuWAcRYU82C
         0TiSMJHM0CgINiGzGGisXs8C+VSA4dWxituKDag6smP+UWEePYx+zxwiIHI8ZfNGylGK
         71U0PdzXCgCLX+EGwk/gpdvs+1+YTkZ/ZJz1GO74oL7ATCrfr0hEhyN2zQOYX8UH/Bcp
         wWMQ==
X-Forwarded-Encrypted: i=1; AL+hErFezdMx6SO7M8uQcgyb1yIwd3NIzk8PlM/rIkgd6g6DGYQlx3GZAHHJiJZUUhLopgLxNpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtVzGc9dkJGdqtmM/CR2xa94cglrvqWv2XXdTH1nY49I969+A9
	mnFflhAs/sEqEeOOQgL0fWVt0FPhp5ZL2QaRYKRUUy2XrM3tJVnuaFmHK0gDVB9J2c9IGbL70Vr
	UvmIxD0BlqxLCYCdQAayIZZ6guj5TDwdfHbldGf2q
X-Gm-Gg: AZFdTZd7hK8f62iwo/FSmIb26rMy4mX/KGAYIWUwWWxFE3HZRtn2udrjfZqrACV9sFb
	ZmeDzmK13d/wAjk7i6luKbnDDCZKm8V9I5y5eo1xxytLOzY5afBZ0FrgykiYL7uZWVqZ4vy/+1x
	Ksw9nonKw7uRm0JJ6j9FkO1eT+/9dQ25ZtX6qqyO9z0ZbCNdWx6iEzV9yM62TULxzx9/Ga+TtI0
	REPaQmNc48j/9ZzXLfKYEw/9PfyYXBxT0jgphgwD6zj2Klr4iEmXklwllzNZ7GmHXaNSpBSCnCG
	+byT29641S0cHjv/Ga0WqQGz5siTAibBKoB7JP4SRmeikX+n0AZ7+pIjZ+aDY7NS7E8WgMLvlYl
	1IUW+vhUrim7Qa/Cx3pdpv0SDDVm2wkDVYq4+C0TBf7VuaRwCkr8BPkOWqII=
X-Received: by 2002:a17:906:d54d:b0:c55:9597:ce0 with SMTP id
 a640c23a62f3a-c56a3525c4cmr482539466b.12.1797626458753; Fri, 18 Dec 2026
 12:40:58 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218202953.3275-11-gsmecher@t0.technology> <20261218202953.3275-17-gsmecher@t0.technology>
In-Reply-To: <20261218202953.3275-17-gsmecher@t0.technology>
From: Joshua Washington <joshwash@google.com>
Date: Fri, 18 Dec 2026 12:40:45 -0800
X-Gm-Features: Aa3M54qdIF7fx0d8V-H2zA_N0CmSf-9iZ_qL1kn4ylGu54wzOKchSLAkl21lUu4
Message-ID: <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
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

On Fri, Dec 18, 2026 at 12:30=E2=80=AFPM Graeme Smecher <gsmecher@t0.techno=
logy> wrote:
>
> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
> copy is leaked. Free it.
>
> Compile-tested only.
>
> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for=
 AF_XDP zero-copy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> ---
>  drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/e=
thernet/google/gve/gve_rx_dqo.c
> index b4dbfb1ba39b0..d40aa660325ea 100644
> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, str=
uct gve_rx_ring *rx,
>         err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>         spin_unlock(&tx->dqo_tx.xdp_lock);
>
> +       /* With zero-copy, xdpf is a copy: free it */
> +       if (unlikely(err) && xdpf->mem_type =3D=3D MEM_TYPE_PAGE_ORDER0)

I think using the mem type here is a bit fragile. It is mostly
coincidence that DQ RDA uses MEM_TYPE_PAGE_POOL in the XDP_TX path
when XSK ZC is disabled. I see that using `rx->xsk_pool` directly has
its own problems, as pointed out by Sashiko in v1. I have some fixes
prepared for those synchronization issues, but for the time being,
perhaps a bool (e.g., is_zc) passed to gve_xdp_tx_dqo would be a bit
cleaner?

> +               xdp_return_frame(xdpf);
> +
>         return err;
>  }
>
> --
> 2.47.3
>


--=20

Joshua Washington | Software Engineer | joshwash@google.com | (414) 366-442=
3
