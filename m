Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503679;
	b=O+8H5zjv6q71pjIIshvYsE3uLJT8VUVj2ps7Zv6b98pyMMPG4uILMRkHrFdTzRzUkyoB
	 oA1uOv3nZzOiC5lQIZ0ycZu5IhDyHnd4zaxHvtS4L+aJaNUmZ0sVsc21l833ioqdwVetj
	 NbX1NA+uM6CZJRVOyk6ARdlqrpfNn0N8G1DrmdqANfq8OPklMWPbq0ClPPd5/XggbC01o
	 4+IeuRIdPf0TI4rX/j5eT7UnijmG3cVn0I5tmRl+6OpXRJwCzzipDXsq9L2EBpSjTYZ7l
	 ClBeAz2BVQBf0VIVtG66qr0A+1ajT7bBj0/ECLPwmUOCunZ1cqCF3yo89AjfhaVna4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lfj6AsLIW/HKZ8GZTtr+yOG3na0VybzWvXw6g+PIIqI=;
	b=vVZDKkk5zJRKPAECS9LvivZAZEgzN4okry3BlAmEbRrqcfpP2ZwdBVtNxP0dc4FVFFSA
	 iJfyxyS4IYQ+EJ21YjT/ryUt7E5MJ8nAOvHdQ0i9RFLo0Doa6RVbMnW/0S1tsxuc6Rr6W
	 tRX5WOdssz/qhOexSvg206H+EU6mgRetal3GKP5lnPH9GQDLlG/7ryLJ8OF8wi4r5pdnL
	 J+CnJ9DuGLTEGJped3b3GT/9IZ3v88H8FbKoQmT6kBpfWt2DXo/Li4JdnIgxSdlUpL/n/
	 shgCPkVGNDnxy/DhwNSX5IMN1FicOtwHHczl18Moo5aPnTFQOr7/6skdT4JTeZobztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUexiABU;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C099606A32C
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C099606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TUexiABU
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so313572f8f.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 02:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503678; x=1798108478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lfj6AsLIW/HKZ8GZTtr+yOG3na0VybzWvXw6g+PIIqI=;
        b=TUexiABU2SsA5BWQSmG96AAzldRgCp1/WB2Qiwtqqk2+BQ7Bx5UsGTHLXHkzAxE3kC
         FaEfnNoWQWz8rP4nwM4GpYM1rX0fXA9lMDVk7Jq2+ph5L0DQKcFV1AHmQeLeJ+v+dwtP
         bVRuIJGiqIy7gOivf45r9NOUKTyX0w/W9fwkTgk79H4voICcVFIOKQ99xZu/Wdn4wZ6t
         dnyJ/siMnDaXwTFnFafNlSruKxSVEgI3wrrkZlr5vzIagsxG5Jss22uJFOaxBmwPj6S9
         IBhVroo1cxGZn4B2TM0yccxnTkhTrmbAboWDrAe8Q46FMVLU00b1HiS4Ud7ZfWpZw8o8
         Zbxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503678; x=1798108478;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lfj6AsLIW/HKZ8GZTtr+yOG3na0VybzWvXw6g+PIIqI=;
        b=Q9PF2iLg7uQXimaa08MU3yVcLYZg23E4FBJWev3uaqLzW1wxVoBBwlVxFEU3yeH15B
         U2wJmwMiGFFXGtEVWyo0LH6CpsG5y76aXNCaHeUSXsNgpRHH2Sy4mwkdtAoAbDAktk9I
         BDvpteBfaETQrhNfNrUjOCKxxQqFQdZG7iug5tqPBI1AKKGvh3n67CrntJq55blwXeLS
         bfm/bito1LztNqxC8HpB5t8jUbzbyY87H3SFeilfdcoLyvOD0jcJHDpololoC419V6Hi
         SaneJg1WTKdfH15AHxIlXdxGIBFKelzZ79R8KhAcetfMCMoLHA2jT7ZVWYnhbevp+Wh2
         mJ9w==
X-Forwarded-Encrypted: i=1; AL+hErGMeEJPVh1fLrf0lSceDD6jDkX5AyUhVTr47VZ+k6HKroukWpeTNCmFXlcmO+//TrkCxDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX3/Ye8cS0y096NulV2mCu2Kn5bxPWyenVPJmvL7tkOcEJvaCm
	fwDNHXJe+ZOL0H00rTk7kjahvpHyKa9fCLFOtKXKauMh+KG9Zb88xxFO
X-Gm-Gg: AZFdTZeUvHHuDzFhbz5ygQof9gZuUv5nUy0DeNawKuZ/0XbpePF/Oa1K7iSQ+AduZUa
	XfTgvz3ea2kMgUGztsJYBUzO/VGiv61FFfPa05EPwfs11eS8uHXhuNGfs24mTqGAWCVMoM8lBO/
	vX3EpHLlpq8uzkU6+y1o4OroXFNU0dvCvA5ZF56WIOXaFWDV0q9eN6dImCNOApqDQFhlh6H7CZ0
	C5VSuEldiRM7R6pByx4VbgfulL+B8yiRLv/2Yn7E/CNim08qEXy6sqr5GQNyIXqZbfet/VE0cB3
	tSydFRN1JHXU33iX4BK9WS5RTxl1CR6rxNt9U7Ri7AScD5UIIrV4yqp+7ytmhMmtxEJ5ROvcUxX
	VXZnolny0MVvAx6TYa2m1PpCN/9owdCTG4h5SYd4weivhayGnRi2oOpsgH7YHN8AQp7c5o5Lx/z
	IoLnV/KR0pOe+5Z87lXVpqeYWeulXK+JZGzdf0p38BXbXvPDXgQkGXg6YfNcw6bERIbWhKs4Sm6
	mXf3TNozwkkGXTe9CPgWkI4RH5uHTMCP3CQXJ25OuINUr7TGzFk+UVj9wFpmP9QKaNDEhhM2KfS
	hxuHY4Sgg9OqCsdxx/PmwJa0Y8LL7TqDUO/HmFKzIFfGKZPMZ7h8SWF/
X-Received: by 2002:adf:e004:0:10b0:4eb:4466:be40 with SMTP id ffacd0b85a97d-4ec1d0db526mr1846599f8f.23.1797503677455;
        Thu, 17 Dec 2026 02:34:37 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:2f01:d976:1373:7a63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm14191002f8f.29.2026.12.17.02.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:34:36 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Mike Bazov <mikeba@sentinelone.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Andrea Righi <arighi@nvidia.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	bpf@vger.kernel.org,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the guest
Date: Thu, 17 Dec 2026 11:34:28 +0100
Message-ID: <20261217103431.1027392-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215155318.112500-1-mikeba@sentinelone.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb> <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com> <20261215155318.112500-1-mikeba@sentinelone.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 05:53:14PM +0200, Mike Bazov wrote:
> Would you be open to supporting externally backed BPF ring buffers,
> following a similar memory ownership model to Andrea's work, rather
> than exporting pages from existing maps?
>
> The goal is to preserve the existing bpf_ringbuf_* helpers while
> allowing host userspace to consume events directly, without involving
> guest userspace in the data path.

Hi Mike,

This would cover the data path half of my RFC and I'd be glad to see it
go this way rather than through map_get_pages. I tried a few variants
before that one: an earlier version had ringbuf.c hand out the pages'
physical addresses directly, which was simpler but more intrusive.
Another used a dedicated virtio device, which in my opinion fits better
logically than vsock, but needs its own device ID and VMM support.

The RFC suggests the ringbuf protocol needs no changes for a host
consumer: the host read the records and advanced the consumer position
directly in guest memory, with the helpers unchanged.

One thing worth settling early is wakeups. irq_work and poll mean
nothing to a host consumer; in the RFC the host just polled the
producer position every 100 ms. If the host should be notified, that
probably belongs in the ownership model from the start. I kept the RFC
as simple as possible, so I went with polling instead of notifying the
host.

Happy to review and test on x86-64 once there is something to try.
Please Cc me when you post the patches.

Thanks,
Stjepan
