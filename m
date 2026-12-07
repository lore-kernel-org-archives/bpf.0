Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678522;
	b=n83M+/GTJNBuCVfHyLwIodyynn6y6Cb50YtA1C/vVbYsDoAA4a7BwMEZiPneoSDriKsk
	 pkXuF1c9ZH4uJSLtfgZqJsAFNiOHJzSxziEv8e25SQUTTlyWVIkJdl5v+wx5q2rZLce9h
	 3hsIaLRLqhWizAgvQItX19AF3kBAcZByDI8F6kWl3uPPpGOQiBtOIV/EOhZ4Vl5E3ZCoj
	 ScuBjB6IILS8atTEwU6N0YxY4YNRwr9fvUxZCC9Uqw6N8OSXpsFgeNx1PjQZtMUd0xDgg
	 +w5m9gn6EHhNdMvrlMzeet/UiRfistAgDbSTcVK4R+FZzAg/e9Lh/IwaBcG6EJ3av6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3B56z8mMFf1Pg/r7fBNkBKqoMlWf0QxbpPJ8IjfGW7k=;
	b=icRTbHwUTmw7d9xDnbgzJ1pGD47EDy+IEjl8S835ZoxtBd1gPffzp8igEI4hcQBUw9Xy
	 sHUqkuHNb8Xxd1nlo9pjgHlF/nZrF1IX8ULSN+2OxfL9xFAspl795Lh2d+0eplXMhh4zI
	 EQDQytAqHpZDY4YfdIakn8ttw9+RQAf/0k0Z33RWr8VJrNewawTsVhC3wT2YM8FS1FMbU
	 q4BhqwZdWQPjDBnD+MiTjmtT+16B/+ihEIY9W+w6csqHSd5waJrDEE9VqNgAblxe+bIV4
	 lu3L7PUCYJA6cZp7GJZXcmdtrXo524yN15nzBQJgwBeXhbz4jaRcXxFIFFeiGb9rJNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Gt06NAqn;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241CA606A330
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 21:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 241CA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Gt06NAqn
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c52640e8b95so497660966b.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 13:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796678515; x=1797283315; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3B56z8mMFf1Pg/r7fBNkBKqoMlWf0QxbpPJ8IjfGW7k=;
        b=Gt06NAqnvCr8WaXyNzj439BZQd/IFSv6Ouo6J5xhPisuZWeukL+W1vADIxHUNbaaOe
         v1nZAUAOh5M3SERZgg2tuWIJU5/v8xeIeUbpBgOFprqD6wta0mgouWtO/N/kX1N0emD4
         JEMZ/N4TzH+cc09YNTuWqPdiVb37r2Z/sxjN0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678515; x=1797283315;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3B56z8mMFf1Pg/r7fBNkBKqoMlWf0QxbpPJ8IjfGW7k=;
        b=TsjwLabPJJkPNKPw7Xn72+yVks4a2IvoR88CwyhnQWVNbwwimQw9JQsCV9a2vVXcni
         JW1v3lqO3EFoZz2Cm8kPcQfUHXdq3goczmjRNiUo18dyZWwIQeE2NL7KnCn9oSCQ5VH3
         jPlGwwq/zV+EjQe/3+bfmXu3CaF+C0ls06n/xcLH+iCywQ/X1wQvyj4Xj2B+J2PDzwbo
         yZ7ePG7acGBrIVBv2PdilGwxmm6d1YtPdkreG6MNgYkNejrXq84wJgmoqhA9xoOgnlzL
         uLlzN2uJRvQ/2tAlRl7tunBAc7tSGyIv/2IutR5pgAUDox3j67D/mKsiP6i0uOCBsHP2
         hMwA==
X-Gm-Message-State: APuU4Z9V2ngAX5+/gccQonHmBdrK+k4ee8NBs2PkpnicjdAmodrndQ4P
	09IcJGOGyv3GH5SCqy/J5QLduJbdM2Z5RtAbr/6SK85U37qCsnXmNyXI4LgxLdqzUMF0ncvD1Ju
	wcQZ2zNE=
X-Gm-Gg: AZFdTZfoxYyoTxYpIHgEnx2rd/e8HbHtpKDTmPMYQFVllPnYlzMVvhfmE2Q6veaVZAc
	I1Z60Pk5WfUGrrFYNQeUKc1xkIMRtoEs5dG4nbjB0HQ2F85Xz4j8cY5yNvKQw6qZMSmLYJPetlv
	hdYNsjJpWflzCKrxEhSstjSsOnJgu0PyH4S8iXBJndPsDlMA6ZIBBaUEKvy9Y4K+ePJqf9Sn4vt
	eGQ0s0tAk4Xw3Kmx3GwDEBUDN90KybsdJWK5k9ieEDbeZ1swPgPI51bJ8hjvFMlIJPGaU54IAqD
	IIlEzXwSyqszSJbzwD9rsIK+ZhGP8e1FCD1pNLd5ZPzOIeCi0nDfc4NK2HUdvc0mWLReJOsLlcp
	GcRTghSeArhQNbc6686F2lRGFHk7l5k+Chw3c6vqqKKocqBiN9l/lpYDCp1Eq0siSgg3ZOFk0ax
	xD7G7ebDRYH79LcpNfRMXIv9MMv2gDkxeR42EFFoZjYN9sW9Xl/8wZ4bZHIAaMqWL/YkuC6LQ/o
	q6D8Z/70FumeVdJarWH9l6/TAzFZuTWxMVQQtaamvzheRbT6j5rlVxOMj/otPKP3slpAUfBwnUw
	SqCVsRvd5rVtXoa5GcpPi+C3jNA32t2CldRNLN32Nl/+pjYXxkCimE3cClerQuXe1DT6fULHxbB
	pM+yG4ZTlQg/t9yzbrmgOl/k=
X-Received: by 2002:a17:907:9483:b0:c51:5589:355f with SMTP id a640c23a62f3a-c52619f67fbmr798821866b.5.1796678515546;
        Mon, 07 Dec 2026 13:21:55 -0800 (PST)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com. [209.85.218.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5573e84137sm25605266b.11.2026.12.07.13.21.54
        for <bpf@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:21:55 -0800 (PST)
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c54f99933e8so337986466b.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 13:21:54 -0800 (PST)
X-Received: by 2002:a17:907:9282:b0:c55:4874:e8f2 with SMTP id
 a640c23a62f3a-c554874eab7mr406991366b.15.1796678514393; Mon, 07 Dec 2026
 13:21:54 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-8-alexei.starovoitov@gmail.com>
In-Reply-To: <20261207205900.4033348-8-alexei.starovoitov@gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 7 Dec 2026 13:21:38 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
X-Gm-Features: Aa3M54rxts77YmihJ1oOBuzdQuMchRGzOTRn1IpkXnB4o_Z0NlFCcEuxCWhI_B0
Message-ID: <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org, 
	iommu@lists.linux.dev, gregkh@linuxfoundation.org, kuba@kernel.org, 
	bhelgaas@google.com, robin.murphy@arm.com, saeedm@nvidia.com, 
	leonro@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com
Content-Type: text/plain; charset="UTF-8"

This looks interesting, but does bpf really have to have this
disgusting pattern where you have typeless initializers?

It's not the 80's any more. We use proper types. Why can't bpf structs do it?

Having to cast to 'void *' is a sign o fa design problem. Could
whatever design that forces this be improved on?

            Linus

On Mon, 7 Dec 2026 at 13:00, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> +SEC(".struct_ops.link")
> +struct bpf_nic_ops driver = {
> +       .device         = "none",       /* the loader sets it */
> +       .probe          = (void *)igb_probe,
> +       .remove         = (void *)igb_remove,
> +       .open           = (void *)igb_open,
> +       .close          = (void *)igb_close,
> +       .configure      = (void *)igb_configure,
> +       .service        = (void *)igb_service,
> +       .xmit           = (void *)igb_xmit,
> +       .tx_flush       = (void *)igb_tx_flush,
> +       .poll           = (void *)igb_poll,
> +       .irq_enable     = (void *)igb_irq_enable,
> +};
