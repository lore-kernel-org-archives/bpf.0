Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041058;
	b=1J+3kR/Fn0X3xY8Bb5oq4XHWaUFyfeLTFuPyHup6GUjZfV82fPT2m5zQRiZ0/hhOA8Wh
	 dxRjsl/cYc2RglPaGvLj35AnOzHmGTRLUMlfGn6hX8Aobjs+mEdlWsIjYhZ99DViEYVAv
	 IGbW0moQvPNIeZyo4rUACbGpDSjuu+WN7WQBQYX8Fl1KYl5ZRAESBWQCAerywh60X/Q62
	 7MOILlWE457vGz7UqyF3BZW89Kd0eeUsqMyLDWfeD/fB/vWt9cwU99x6OX7yKmfqijIzv
	 ROOoz5HR9suIvX7juSUTjXT0rgy/Mqhu9fZ2huVeTUZzKSjtn9L9KF/pqis+JQmfI9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=et7hbHlTXs9GzfMegHF3bHJaV+nkG1s/Jkqe9FDjCL8=;
	b=NNj9FQGAYqJgvRDBya/jno6ysSUtol/lXwh6Rw01MwfnA86FnglYzPEp4LQTV8Ii25r4
	 G/brO/yUTeBhK8Olj1zsZJmpESwRmFmBNMdor4ZR9/pikUQx7dOJN/idwjwSl1UlU4TDu
	 SoLDXGJ+eWE3/yO8C5LCgvvsR3XQ2F72V+hObmPe1hGzUdbyWBOsU4exG8doh/fynFvmc
	 ETn9ga51wnisV4boVn3W+DEWHJDffIjSDPvuUol+D8NFyu8TeDexL/GPceTFyV++jlyYX
	 8PEW2WduxURekM/WX6oAkgpKfh2DQ+KDc4OQzKFQCrMGsvesxYNjSIABAPSS1AwTZ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXCrZkE1;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C54606A325
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 02:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C54606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXCrZkE1
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b413997581so841769a91.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041057; x=1797645857; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=et7hbHlTXs9GzfMegHF3bHJaV+nkG1s/Jkqe9FDjCL8=;
        b=rXCrZkE1ZZWMBmGDc5f1747lwsFPthxY6Q/d7ivm03ANJSYCMlIcPNf6SmfZhQXUgq
         aEbcQWQkoXMUm4bFKdVJpNPj0fACWkH390xCazTCjA+6kXF93VoujqagGhqOM5RUaHZ3
         Fazk2GfV3nk2sApS37h05sY2oRdD216ytJy95nDEC++i8Si2foC1FVTNla7H3+RzA4a8
         x7W9sQeZVTEc6WGNsyhKIYyFLnktvg/M3ZN18kCcVoERHdLFs1Xu6gwvdS33su5cqkB8
         ojQJv4zE6EIILQTfv+3EgTOnUa1WpMO6peH93a0KchKikWmmWImbx1tlHQEPk+k9pFrG
         6zcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041057; x=1797645857;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=et7hbHlTXs9GzfMegHF3bHJaV+nkG1s/Jkqe9FDjCL8=;
        b=St4pCjmUakOGRLu31RShTgka1cgtLJL/oXXah5l/Ihb+WuNruWiuT60ZkRPlGuvs43
         a59XOppmhgiTNAipoxLgr8vdO1pBs649bAK1oNsETV5jXu//eD1pK6Go7oH2cRu2ql30
         tO9tCJH1FxFcZ28WwK52LCJzE8RHtnVKicdP75ttZ7wbNHSFcE8LEDlwFTcMKW/YyOhm
         YVQqjBNi7+1/LAH1F1rxKfgJrwOJ76/DaHQWgPkC//cJ9sWcRE+D4iHJAk34z03A7R/p
         nKsxIJ90I++5W+vgTjoi8kvmMUXk0vYo2n/8c544jfLQmuNDWIKA/iYzIpn9oax8vdNz
         Em5Q==
X-Gm-Message-State: AB4q+uGSUP4MLy96zfxM8a+4uSJCdC+6x/VKHKQ6zbBMUplL2hG5utct
	vogAKhXQIuaSDrxi0nRPux2L8pu80rumpm1u9HZIpyUUcObf+TArDzxi
X-Gm-Gg: AZFdTZep+h2aVLn72EMEk3IGCQ7oXmXsc/4XJdZ49vFciK3XCSlS43Q84dx3JOYJ8mJ
	PyXr4L1jMyXvdr45DT7c4kKvMKTT0Jilwg11EBVdhsNeDx77W/RWeOASZQT/disDEMAia/vR1SV
	3DzDBGrN7wx5GUzjy7Sp8JB/O23vpxQsts7lppFgykpHb8/G7JxeS2U3aFMYUrrHu1DvJs1raBt
	CJsiB4n4v19vTPlqr5mp5yYzbRoVBeL4LdZ4nF+TVyRNsE20Pjea0XLE6rDsbwhD82jm8kfJ3LV
	PwEaL90Lq10d8vcOf6gc7dYttIPeYyf1Sc0md4BXktzAtmhSieCpgD4E2cL7yDmURSEI7JJ9L4A
	ppaLwaXn6KOMuTVpoWs+zYPwnTYhJdqEGHbVTc7FjAHsE1yyvgIyAW6tkTg/QveIA3SCIMx/ob3
	Lx2t+1O8fiF3v8Ika0Gg+S+LNP27vIIc82kmX9S7bQo3udzh53Pbq5EGJprR6neVhH8KkyH+P0+
	VboJBmFioXa4dXqyo5gjIZMEdXxsM3cPTBwU7Zpj7B4XksFgH6iFV6cUrdR7rRbKcmxOmmS+Rck
	pFZSf4do3oFTk0RXavX1Ngof73q3zzZQYgMfFy/XfqD0A+ADhBZHs4m3cKEWwwImJK+G5EfEaO1
	TX7QHw5D4c71BpwKYKBmZprtkdvVDQfuIekNbUMob0UwYv0KGur4Xn6o=
X-Received: by 2002:a17:90b:2f84:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b8e063afc3mr366404a91.24.1797041057132;
        Fri, 11 Dec 2026 18:04:17 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm5992628a91.14.2026.12.11.18.04.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 18:04:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 02:04:16 +0000
Message-Id: <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 <saeedm@nvidia.com>, <leonro@nvidia.com>, <tariqt@nvidia.com>,
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch>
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

On Fri, Dec 11, 2026 at 03:52 PM Andrew Lunn <andrew@lunn.ch> wrote:
> Do NICs actually crash the kernel or corrupt its memory? You say there
> have been a large number of fixes to drivers, but how many of them are
> memory issues? Driver writers tend to get that right, because it
> generally works, or it fails very quickly in obvious ways. Moving
> frames around is the boring bit which just works.

I gave couple examples from the last few month in my reply to Stan.
More broad over the last 2 years in drivers/net/ethernet:

  the log mentions                               commits
  ---------------------------------------------  -------
  use after free, out of bounds, double free        ~185
  NULL pointer or another oops                      ~190
  lockup or deadlock                                 ~45
  all fixes                                         2136


> I expect the majority of bugs are in the rest of the code, the bits
> not actually dealing with frames. How do you plan to handle that in
> BPF?

It's not about frames. The bugs can be anywhere within the driver
and they're all contained, since the whole driver is bpf,
not just xmit/poll().
probe(), open(), configure() and service() are there too.
They talk to the firmware and set up the queues, steering, etc. 
A NULL pointer there restarts the driver.

> How do you plan to control the medium? Are you going to add a BPF
> binding to phylink?

Not in this series. igb and mlx5_core don't use phylink.
mlx5: the firmware owns the port. service() reads PTYS and calls
bpf_nic_set_link(nic, up, speed).

bpf_nic struct-ops can be extended for a card with an external PHY.
It just wasn't necessary so far.
I suspect phylink, phylib and sfp will stay in C.
bpf_nic will interface to them.

> Driver writers always get flow control wrong. The bugs don't cause
> crashes, the hardware just does not work as expected, the wrong
> packets get dropped on overflow conditions. How will BPF help with
> that?

If you're talking about fw bugs, then bpf_nic doesn't help, of course,
but iommu requirement makes things better, since broken fw
won't be dma-ing across the kernel memory. That's of course
not bpf_nic specific. It's a combination of tools/mechanisms
that bpf_nic adopts to make the whole thing safer.

> How do you plan to interface to ethtool?

The ethtool_ops will be added into bpf_nic, so from kernel
and user space side there won't be any difference.
I have a working prototype, but I wanted to initial series
to be minimal.
