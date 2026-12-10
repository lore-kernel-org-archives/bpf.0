Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796900673;
	b=ChUA/AIlrJekyrUa04qTo4N5EcNsCGZS4Hh2Dk+F+mAMbG0I90U8Q887m6+dWh9QyPIc
	 rYIUOfl4qnKdu5Hq5XVFsjALBAUtevJn/sLq4S9e5q3eucOlQ2wKuMJjMHgbzA+jtOiSl
	 n5K4Dc+bIro+eddkg1+PsAO5ZK5kAE1ScGsSsc3NDXf0gslOJ+embAlAQ5qXvrZHBsEHV
	 MaLK9Vsu2ZD9LE0ow6jV66gQqQxBxp7ND2wi77qYc1re1AVx66RBo+7jrHYnN1nnzjBra
	 NyqcPVD6KM9REWWOUqkGeQ7C3FHLIYApLJQIK+ZyUxomY3nDg0sT+FoCzxUcmj3WodQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7wF30/sHuLUVDqeXMqkWwolYuWyBmlL59jm4aSUFyBY=;
	b=4TJbaODvPgCj11BwQN7u2/b3am0RxKCiSFEsXC530nuMcxcodIayhhYyHwW5sxDtgsLK
	 2MLUQF5Pkoenv8PgCUkbyCgtCiQebREqkrsT7D1H3RjNYkMuhCSRrLLUqKKqxDPAvnDOU
	 RL0omAPePGKTrXH+6JjWU9pnOehqTiitpV/4PZ455ABAylKy8eHSLm+1etCWHMsgBPO2A
	 eGiEXKIImBXRCGuTSzmP93wNXuBp0+1TCm8299q+WnY217HOwJd/37Oo6G1pPS5GtBMZk
	 87yczC2LOrTwI4zGtzEEOX6MylZk1EeKhMSivltUuyk3NdD8QvUY9laY7d9Ahy1ORFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQbb7bef;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84820606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 11:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84820606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQbb7bef
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso315783e87.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 03:04:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796900672; cv=none;
        d=google.com; s=arc-20260327;
        b=qv2FzYcNnqgQ66ZeSEpgZBrXMndSnzrrWIJzT2fuWVTaR2Ao9fr3BdDLfn5AG8xnIo
         zr+kzSGo1GV/45e/VE+t1KyzV542FR/aF8QwfuCHWgOTocu3uCQ3c9B+f0KEDdxyDH8z
         NUhGdARZMHHunHG3NLdYA6LcLkd8h4MD4P2ZEse7eXTWTHSR0RD8zbvqcKMrqhyUu9no
         PCNqFwoAuV2bW4BKS8LtbJ4coIJ/F2lAd5DPrO5T3u06fQwEzD1kS7fH8F+vv7c5O206
         QBdnzujHP/SSaFQYQORtds5He5mELKpzvOZ50ZEaWI3JLrxN2Ui/0W47CXV9RnKHvveS
         WdIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7wF30/sHuLUVDqeXMqkWwolYuWyBmlL59jm4aSUFyBY=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=CL/jLNdVvkRCGgUR0tVQdT0Uu/UBKqUsuwhz18eyhJnHTclonV/X9AaClRextJNugo
         MpZYLssiM6tbDYHuINNLVJhwkPHnCJYBoCNNlVXQtZ7btB93Zn9pdLsqxMo4yBlgB0T3
         Iv1KPlGviRHe8Nh3d0skU94Bp0yciti4vBWsyFz4a9vQwu8/kQesRfPIblwFMBolwpOt
         LiLgb3FZfcCSRDLXnfpPyPOFshQNAgiQirLkkE8+14yv5p6AWFOhNwTFNOMN6mAK1Doo
         /JgxEgrqZPbcp61tA3JWAXiozSpr4rHQmLehAB1u9eo28hSjm+XvAtblLuCUlfAgV9Qu
         ZG4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900672; x=1797505472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7wF30/sHuLUVDqeXMqkWwolYuWyBmlL59jm4aSUFyBY=;
        b=DQbb7befGBaqoJ0DCE3ThpvyA2/poJxQS+oF8cKD+gPyXk2vyC7fHdN4x0JYI45poP
         WD0ljcT1BR0UnCDapoDQJjrgwri9DNGpHF25CTqEyZYftCg0s7n/8qkoWTFcXJPSlTQx
         1AeDOZMNGHK4aAW4vdHcZwiOyhLPmwEY3/wvi6QU1SCcwOVGsgg/VU7rAIx0/nzJ08cs
         9qU/yB6qbhefrSr5FCSlI5+U889tQhh54tbHb2K0ikuZMf9aoqLj3jhetkZAfmiex3k0
         9Pnbv10JDWDSeWwihnC6vsHHVClWc+AdNchYfUs4mXw6rxRYVM0W/UHVnehWcR3rjZPO
         oJxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900672; x=1797505472;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wF30/sHuLUVDqeXMqkWwolYuWyBmlL59jm4aSUFyBY=;
        b=lq4nfcVVwZEPs0yjHooaDIaWy6WMV7jVmpyKZ7GYqGG9mhXRagixXOc1BavqF6bu+J
         YfrQwg53nsIF00lJH/g/4uDtw6HinWL5gKNYlkwf9ByMdc4RQ7edIjA6BhbEtO4xEyvV
         LXPBP4LhuwOxv/kIV5o2aURTyWYvEa9TMIAT4xgTK4KYRnqlZMZu9GdXPZBLWN7g0fc2
         D6eLDw0dZyig6LhJ28Ofe0LKL4kl8ESeXX1QSMYEbvAcmFTLdRrlok097ny5AllvtKcz
         gXgTjKJ20r6HrMMCyAjd2LaVF0W7Gt7WewBy4+igs939Llh8BY6dsoYDmj140V6MR6Rx
         wRRw==
X-Gm-Message-State: AB4q+uFWbWt9FBeJJhWChX+wuA7RMVLdAi7PpF/h1qMH6gAGoJ576viH
	YNEzDH4deQy9gUf8UGUuhFQT3Yup0ylg0CwRNK+u4oo0uTKacrN98CR7BuIg5wh4WCRTBlij/0s
	O1V2g6wcG3KbFEidpgGorUma803ehYsw=
X-Gm-Gg: AZFdTZeJ63Lz8ZbyaWvvJd0NBrsLHeIYJYvrNfrxTBQrNt6Y7klntL99AGB7/iIeL17
	NUchb9c6HIOjKyqMgLLY/UUn7G1kBUe9j6aym3dLaaG8lEOGYZ0jL9BPlhioURSB1Eb71IniUNC
	5tJqQB1MgOIvkMWDvzGfoYGPKyG1TnIA6dN+3nblgbdEKKmRJtf18QA3SfFyjvmCzUl+4dDvDVF
	FioIRQ1gdEJpG8oOnFM5kQFKrCzI3VycXdnmwW7ZPVwpneZDGUjrz4BkUtmlSqGX326DsjANa+q
	yeT9LQWjzdv1wZDDuYzy0iAdjWauDB0xcLIHieRrvEtLgA9O6IUYx9gVr8A9TFPtecx+S/V1ZqR
	lt6VIrvEjw1uelv2h99Y2N5o4rmrhrQKJCBZJSBBp0pcQS+JwM5vE7Ag6Du1Lm/Yu9E+TuHIiJc
	XLYdhuUN4Ou9Gwh+0r5WTiWeYjc0uzDEATicRI2ujNmn8zCseX43Ra
X-Received: by 2002:a05:6512:4017:b0:5c3:94a3:881e with SMTP id
 2adb3069b0e04-5c3b49f76a2mr1284784e87.8.1796900671398; Thu, 10 Dec 2026
 03:04:31 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209090933.58563-1-kerneljasonxing@gmail.com>
 <20261209090933.58563-3-kerneljasonxing@gmail.com> <sashiko-outbox-260626@kernel.org>
In-Reply-To: <sashiko-outbox-260626@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Thu, 10 Dec 2026 19:03:52 +0800
X-Gm-Features: Aa3M54qbzqyNDm86xBg8Cb1gfoClyf5pZq50Aley2zGdjYhdYlrf3GXo0qE3HR4
Message-ID: <CAL+tcoBmqtrjSGS69sNBS=Yy4VdjDKtVC2Q2C5k9ua3WLAE7Dg@mail.gmail.com>
Subject: Re: [PATCH net-next 2/8] xsk: group control path only members of
 xsk_buff_pool together
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:10=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] xsk: commit message misattributes xskb_list updates to
>   xp_alloc()/xp_free()
> --
>
> commit 9d3c65cea5e9bde7d22d53f2e1df491de3819440
> Author: Jason Xing <kerneljasonxing@gmail.com>
>
> xsk: group control path only members of xsk_buff_pool together
>
> This commit moves dma_pages_cnt into the control-path section of struct
> xsk_buff_pool and moves six data-path members out of it into the
> data-path section.
>
> > 5-6. free_list && xskb_list: both updated per buffer by
> > xp_alloc()/xp_free()
>
> [Severity: Low]
> Is the commit message accurate about how xskb_list is updated?
>
> xp_alloc() and xp_free() only touch pool->free_list.  pool->xskb_list is
> instead used on the multi-buffer zero-copy RX path (for example in
> xsk_buff_add_frag(), xsk_buff_free() for fragmented buffers, and
> xsk_rcv_zc()).

You're right about this correction. @willem Should I respin the series
to update the message?

Thanks,
Jason

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209090933.58=
563-1-kerneljasonxing@gmail.com?part=3D2
