Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185829;
	b=cicE75SYD1HFwlqNu4VXOaC0nnlS9WqffYNbZBpKpHow4l2cadE87F6SqPQuLurcBefT
	 PL1bUubxude5t+b2wRC12yFadEDU/QhfuLkF6qnuKZgUBgKwZUikD4x6eo9bzQkk7xfEp
	 PWE00c4iwRkJ9NrSTmfeuUO7x0sQxN9AYqm8FXzxt4Qoif3KcMlxgkMjXaWq4+Q+QTuQQ
	 WefnOQqSCgCjfYrUUZ5hVlMMjahJFkP0QTnEB9vMMjUGWVPce+UINzL1FM12pbctBtQYZ
	 CRJhNoNqAcSrTDSjun4PUVawNjQYbgulGY4pYkANOVBn1T9fU1WS0jn5oWyorHypCnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TYqXW1G/Jsu033SsVOWquMj6I8Q77EkatmG2uxBY0SA=;
	b=HmLYspxA5DPA2RjPIOAEFEsiFCdIQ0cOhySes4UvbuGqOxunKYeEPs58b0sYEN0jdmiF
	 CSVfO3AyjMeE01iQh8KgBKFc0OrnnROXGy3er2JpJvTWkUQmgnAeACjrK2QofoS/a4dGP
	 i53FggT9i562wsxqJyP0+lFjPB5JyNY7eKF4sVlDIwV8LOBYra9yHeo7s1RpJrahi8uDi
	 iZoqWoEYF7trSBQBuD3jCeAiMtkB2VwHFiO8hqonrzD+gzgcfDYZRACuz6ZzW7ENlj/G4
	 OeE9SFgonCPbLph2QhM+lb7pBeAotI3XSBfWPIU9Q64bLASVTGFr1s+ODkSnFIasRoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Adx3otA5;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FF0606A32C
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 18:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05FF0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Adx3otA5
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1649625a91.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 10:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797185828; x=1797790628; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TYqXW1G/Jsu033SsVOWquMj6I8Q77EkatmG2uxBY0SA=;
        b=Adx3otA5wENAW6zRO+4JMk2R5y93qMD689TiD9Xnrdx07LFTZ7MiJvj5S7ew0XEB4I
         xTVDk3MeXLmy0vSZWzWPFi2++t/wnX3FAFV+A2fyva84TlRPdc/EXJg6BetxXsdEvUxt
         1iqFH9OnbiODqQyv3ZdeikEqSTNUrAGJqKtEOEMlbDzFGkTJ4kvREmQR2Bphx+dY6S0j
         KXdvrbW1fcCcc470hi45/AT4J1JY2lgbWOj2Tjblvy8If8AdJh3rRJAm/eNWiJaUDrfr
         OPE0//s+MBe72a1X+8FsKX7l9cOv7qrgprR6oxm8bbTvVY1OdnqG0IoAfEnbpGr7nIN/
         GQnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185828; x=1797790628;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYqXW1G/Jsu033SsVOWquMj6I8Q77EkatmG2uxBY0SA=;
        b=HsMie/5dDC82Km59w5Cxv+g8j9HwvqIQwGVvP0rvT0PGvpsO9gdwXhhJNt1V6UBWQ3
         ihAoJJ+GAOfxnjsa7NB1Qo7BdW6FGfYZ2czdtH5YDz4nufYsT8GR4IsH8k3AwDRKL3nC
         R9m3+yodr1WFbad4Zgkz2IAxSq+Eao1kqTdKrZ87oNKUtWtJ9Pa3xf9TcutcoUCqDLl9
         8eMYmGxGCTy+jQ/VXAmxNUkvQg3ARWayRIVY2934TuH47LfJWUKPz+I0YPXKWFLdVTwb
         E09Vh3uHXAuhdwz969ScOow7UUpBYRHTflT6uem+XfTrNMPpms5EiSFDzunzdMOo2zXz
         +vIQ==
X-Gm-Message-State: AB4q+uHwLRB/kaH1eZWvc84vJ6rb7Eo1swQKArwvsO+RDLXwgwaoBbO6
	WHDTndARhcDs6wxPDnw+I9ezjlDqiP1wIfPa0Jq1KKFsWY8V6MuJyc8y
X-Gm-Gg: AZFdTZezEIgHl1qLhFO58cFxHs7ue8mdXgNpUHC2Rqg0Hw2JnDMEohqvLYRPeaX03X7
	rs9xUUPgJRbW1Ga07VDEssckBZc3jdpArYjTzQQRCUOUrb6+po+ODN41gha6QfdnBPCyo4Y2UcY
	ncTzCNJiOyTsn6C29vef5W5DtYPyNGhcocb+noxTfV24fT7gdELqIfxAIbAyWLZvEihWotpaCM9
	XDCaxmu4vjDH5ylGhvCSdFEiWos/jupU5pu6wcoaPie2z9LCXav4/sAvkfGAYPctXRpq/3E548X
	isZ/eYhOneq59n9zKw+rLQG+78xrBG1LiI+ub6xCzsYvt1n4XnxbJWUxrm/I/RS1iGZVg/b+a1H
	2R80FfbA9uLowmD9FKpNeZHIZr+mTMScUcLZXI1AguoxdLPGgnxlxRDMBB0TaymM9TG0XCYHhw4
	njesEbHRLDrausaGyipAa3BifOEbM0I63yEXcdqbvhWHfAUmYk1DfmLM5iL1mBz1+GhLya7tZpM
	VF4J6mg+rD4t+WiWC0imd9jWqLz/ZFrsqJilIK3Ff8HO8IDw+E79chugainFgTGa8b2lVXG9FKW
	x4VYKdlIBKiJKSbEJJC5LkVbfMhNlRj6TQlxQ20aCJtzVlRd3MlL/MbITkAty9bMIoaWpP+rYda
	4auDWkl83O7V1qLJzhFcRoM8KgY7Xb1CE2bU=
X-Received: by 2002:a17:90b:1a8a:b0:3a4:b0f3:6597 with SMTP id 98e67ed59e1d1-3b8e029200emr3918671a91.0.1797185828121;
        Sun, 13 Dec 2026 10:17:08 -0800 (PST)
Received: from localhost ([153.61.198.249])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm1378083a91.4.2026.12.13.10.17.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 10:17:07 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 18:17:07 +0000
Message-Id: <DNJT7F7P195Y.2582RPGV96IVG@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 <saeedm@nvidia.com>, <leonro@nvidia.com>, <tariqt@nvidia.com>,
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <cfd8f037-3987-4144-b1a0-fddf14849475@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch> <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com> <9ada54af-60d8-457b-9fc3-6b4ea1ae671c@lunn.ch> <DNJ8QPPJOSD4.JM1R6AHPUH9W@gmail.com> <cfd8f037-3987-4144-b1a0-fddf14849475@lunn.ch>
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

On Sun, Dec 13, 2026 at 06:40 AM Andrew Lunn <andrew@lunn.ch> wrote:
> I don't know data centres too well, but i expect those have enterprise
> grade firewalls protecting them, and a BOFH maintaining those
> firewalls.

A firewall doesn't help. Untrusted workloads run behind it, in VMs and
containers on the same host as the driver.
9a24799e219b: any user could crash the host through mlx5.
2156a29aecff: a VF could make octeontx2 write out of bounds on the host.
No firewall sees either one.

> End systems, devices in SOHO, homes etc, are much more at risk, with
> maybe just NAT protecting them, not much more, from whatever is going
> on on the Internet.

That's an argument for bpf_nic. Nothing in it is specific to data centers.
A PCIe NIC behind an IOMMU in a home PC is no different.

> The point is, you need to show the framework is not specific to one
> class of device. A USB-dongle would show that message passing
> transports including I2C, SPI, etc are possible. These are seen in
> automotive networking.

No. The framework is generic. The ops are what every NIC driver does:
probe, open, close, configure, xmit, poll.
Rings, descriptors and buffers are up to the driver.
igb is programmed through registers, mlx5 through messages to the
firmware. Both run on the same ops.

This series has shim for PCI. USB or SPI would be similar shim and kfuncs.
That's just a bit more code, not a differenet design.

XDP landed with one driver, mlx4. stmmac got it almost five years later.
No USB driver has native XDP to this day.

If you think the design is not generic, it's on you to show why.
Which part of it cannot work for which device?

> stmmac is probably the most used ethernet
> driver, since it is used in so many different embedded system, and
> embedded system outnumber data centre devices.

You asked me to look at where the bugs are. In the last two years mlx5
had 47 fixes that mention a memory bug, ice 22, idpf 16. stmmac had 6.

stmmac behind an IOMMU fits the same design. Without an IOMMU a wrong
address in a descriptor corrupts the kernel, whether the driver is in C,
rust or bpf. That's a limit of the hardware.
