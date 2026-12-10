Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881392;
	b=WwWKdm17KIyCxdDGgYKs9JjVz6EUgRA6uqBhKHGke1dnpMXrP9/S+Gn7aAeMetWgkuv+
	 0aVfhKNgiKIkowCXYLRaaPb0mXz+YexJbRP6bjuP/ps5m6JeSaQZIaWWOyyZUSFaDrbl0
	 fFwZYgmNzU2fUQh5eC8DQWarb9qrf3QpoxCsEJS7M0SLiUg9BF192xD712rTzA4kVEJSL
	 yGqzdReZd5l87EBhWgeErbthaUg4uO+HE8A2N9muBqtavO9dkl3UMSq3hQVUa1cfU8u4e
	 CmGa46U8IuHSRCuqxaq1obCFx6w9TFk29X9HDr2pHjlr6D81RcSNGZIWdPi9s8RGmFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EpGhlhbja3sy9cw5DqTRnluUgn3NQ59mrsqG7IA22Jc=;
	b=sofr6oDa1Y7uXezTHqjTCIV8DSoKgPjR+LTfgrdmwQCRuGOEikkRueHNMQqekc73CZat
	 6Ktj6pR+Iu4MQOqudhwzz5LV8gq5xVz82hlcd43wOjlwTYmdmAeV2x9xTTEjjUy8bZSD9
	 Gw6ZamH1kHDYaF1CZ4FaQKhIWSNu6x/7qSHVOZwPN5yRRjtOy9AdLPF1ERxDTh3iJCC/H
	 dv358zTCpB1kgfwP0pHYfj6/8xoyCGqok28FO0HBs5bKXZrHitN1cL00uod1Bh8gwnG1b
	 +eGr3xCpaH+bA7gzKf71BL28NsQNiul3RyhvquulzzximANq4qUbuVwhrRhTWMz5Rug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWjhg5TY;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2909606A323
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2909606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWjhg5TY
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso740870a91.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 21:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881391; x=1797486191; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EpGhlhbja3sy9cw5DqTRnluUgn3NQ59mrsqG7IA22Jc=;
        b=lWjhg5TY+m4g4sHyRfWhVhdz+ZFiHLl1z/g1/mLxN/571T2zTIdoNqOXnsPtk+xw3O
         xgnRANzr6ASKanKO5SJGKfjAMYoL8cK5VS3/II6HGvPYmNGRQxjwn6qyq2g5hhVW6YRg
         Lm8zgUf/iu0MTWqPBCT6ZSaJEuDvDuwKd1v9S2vaMGOMjMGFLDTHkyPi4lDcMRYOgThm
         2hFvcrrCQLlKX6izVJz9iTwgP03olMPEGyBleNl3a77itkRRFxZifKjudgaHpWfjBNi/
         TDrXpanl/8354Wc/sqLBWxLtcGKFqQ4jtqxe1t5Oy1luiQ30+zCda1M/Q6LIUV7Oap0W
         Ahpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881391; x=1797486191;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EpGhlhbja3sy9cw5DqTRnluUgn3NQ59mrsqG7IA22Jc=;
        b=wHSohSJjMeXhLTK2q7abOxOj2JVFglQul2URH9suFrSx/7t4FH+Q8s9wZ9m7wKl+gc
         lMMzxOWUq73te8GninqO/OveHgFjw+v9KT4sCHDCH5kIsOEl62tW4ahUSC2Dtq2ZSfgI
         9ZhhVbbFTHVvMMA2nIOppg8+LmkwcTLWk6anquOnIsLzGdmG7rQzUNpDAZxnnmdT5hB3
         EoGuN4hRuCiGyDaLF8Q1Cl+l/kysv4Yvs2gdY7fnpOlcqYbp/1Bb6QLih8sQiqUSB/IU
         jvoVp2ujy1In+omUimvexLuyROE6Ctx4YqWHG1DCAojhtWQwF26XwBYK968LF/Goq+LC
         VoBw==
X-Gm-Message-State: AB4q+uH/8ckwSPaLYI3WQAGHHvUM/6sta2VI/c5QORj9vCEgK0hjMk4v
	HFBMeDEslhLs+uzg7VquB23ZOlD+DN6fjREjjnwn15l+b7Yks7XzvRxW
X-Gm-Gg: AZFdTZeSCFYgdsWKalPXEn+xUF4P3MdUqlJ+Nj+Dzjc3DA/88xV7WsTFNyfgDPL5qz/
	LXuJtegGnPXIegkMXPMipg8qMFWzDr5F0RzdCTHsg1XS4i21/tHmy2CEbAUTaAzSUdD1M3XJLur
	DLc7vmEBSvRJ6+r6AZZnCR3TUSBELGt38/A6ma7vLMtXPVVtt+fyMAhO5oSuGplHwYFsRB6yQro
	qmTLI2jl0vjHMqzS3ZH2rP6F6oX8JbQAYN/GRqQImBL2+YUSWQcNKPN/a/BgXRC0IzmPr6GcxLF
	cxAKX+t4unVBvGGy42NEtoi9cOyST7sCZsHQreUEjuIYR3xO8GPMiVSr9iBIVrtVRWKAE7Nm9JI
	97sWQiPhtJaBzQd+EoN2pWr1HUC5Xt+YPPCu0uVDS/6p92GNi2M2KM0RaJ5kJZbCISYZxi/VPZf
	eZguavPqMsIKTN/89AyQC7H/2m/1rayITb2ZNEwRg1fuwf5750cBIoRdMbD47QHpZQBc0fdfn4I
	O5Ih4lsDiTuDqF59Cj3zQNuKvbrIxnblNo6yVSr2VojSrP3YxVOtXfk486GddODS3ZF7woXQkd9
	lqll2BiLfO0vkQlvTlfM9WmSMrjHz4USjNpicJP2TTR6uj8t3HrUSx8Xr1sC1VeBM3sRqZ+XT7w
	15Evmrc+MFPXec/niFBOl4SvywVUPS05l1g==
X-Received: by 2002:a17:90b:6cf:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b86f6b8832mr5143142a91.10.1796881390847;
        Wed, 09 Dec 2026 21:43:10 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm2184912a91.4.2026.12.09.21.43.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:43:10 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 05:43:09 +0000
Message-Id: <DNGTAIO6VZ3N.3MU0SLW28R066@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 <saeedm@nvidia.com>, <leonro@nvidia.com>, <tariqt@nvidia.com>,
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stanislav Fomichev" <sdf.kernel@gmail.com>
In-Reply-To: <axn5Wgokoc6j5mRg@devvm16445.scu0.facebook.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <axn5Wgokoc6j5mRg@devvm16445.scu0.facebook.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 05:18 PM Stanislav Fomichev <sdf.kernel@gmail.com> wrote:
> Do we have any examples of serious security issues in the drivers
> themselves? AFAICT most of the recent issues were up the stack?

few recent examples:
9a24799e219b unprivileged user crashes mlx5.
62b68b774f06 UAF in fbnic
64dcbde7f8f8 crash in bnxt
c0aceaf65b70 another crash in bnxt

There are bugs, RCE, LPE all over the place. Got to start somewhere.

> Any plans on taking a look at the other subsystems that deal with untrusted
> inputs, like file systems? (basically wondering why start with the nics)

I have no experience with file systems, but I imagine similar approach can work there.
fuse did it, so, I guess, bpf can hook in similar places?

bpf was born in networking. Then we did XDP in mlx4, then mlx5,
so I can judge the design of networking pieces and steer bots
into reasonable struct-ops api that imo fits overall networking stack.

> This might be a good excuse to work on netdevs in rust? Then even bpf_nic
> parts can be positioned as hardened vs "unsafe c".
> We'd need somebody on netdev side to review (I can volunteer) and the
> buyout from the maintainers ofc.

well. there is rust-for-linux and there is rust-bpf.
They are quite different.
In rust-bpf we do panic=unwind and using bpf arenas.
rust-for-linux promises memory safety.
rust-bpf adds on top software fault isolation (via arenas), no deadlock,
no hang, no crash guarantees.
I say bpf_nic in C and bpf_nic in rust-bpf are equally safe.

While rust-for-linux isn't really an answer to safety and security
that I'm after.

I still need to push few patches into rustc and into llvm.
Then I was planning to do bpf_nic mlx5 in rust-bpf and compare performance.

> Why do we want the drivers in the tree? If we can give the environment
> that's hard/impossible to screw up, maybe that's a good excuse for us
> to not spend time reviewing driver changes? The distros can package the
> drivers for a seamless user experience.

I think bpf_nic drivers need to be in the tree.
If vendors will not volunteer to maintain their bpf_nic drivers,
I can maintain them. Not a difficult thing to do with bots.

Also consider hid-bpf. All bpf progs go into drivers/hid/bpf/progs/ first,
but there is udev-hid-bpf and people do ship out-of-tree fixes.

All production sched_ext schedulers are out-of-tree and I don't want to
repeat that. See bpf-oom thread when I insist on having builtin bpf-oom prog.

> Btw, Kuba is on pto for a couple more weeks in case you're looking for
> his input (I see him explicitly on CC).

Good to know. I do want his input.

> Would be nice to also get a sense on where this is going long term:
> - What are the plans for full feature parity?

I'm not going after feature parity. I was planning to add bpf_nics
with features that I need. If vendors/whoever wants to add features to
them, then great. Let's collaborate in the tree like we always did.
But there are limits. Take mlx5. It's a jumbo driver that supports
all generation of connect-x. Some of that HW is long dead,
but the code is there in plain mlx5_core driver.
Do we want that in bpf_nix-mlx5 ? No.
The drivers need to support only modern hw and aggressively
drop old things from the code.

> - Is bpf_nic the new meta in driver development?

Too early to say. igb is a simplest thing to run selftests.
mlx5 is fully functional and tested. I have couple others. 

> - Should we encourage new driver submissions to go that way?

Way too soon.

> - Are we gonna rewrite the existing ones on top of bpf_nic?

No. Take mlx5 again. It covers all hw including rdma.
I see bpf-mlx5 powering the card where security is critical
and mlx5_core handling a different card potentially on the same server.
Or mlx5_core powering the hypervisor and bpf-mlx5 VFs in VM.

That's my thoughts so far. We're learning by doing.
