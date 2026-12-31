Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690351;
	b=bXqhOS+OScxcOYZpiX7T93BzTWOZp6JobKjBl8Smrhbg6TcoJySaGBSNsBFnDjqQ3rl6
	 0gEK1qQBK1PJNQJXbDdjBscqG5jE6dWvzEBrTvYnRurbKfESjHHpIAY2y9AYOCUXE1fSE
	 1U5hmJV0KBoE5jgyvdmd5kQNguRLTGFyKMRmKUwynAQ40DASErZ6LQAqs43nw0VeEu4kT
	 UfvhVkt+D8SCpTVCJj6Y5fKQvPoxIdykNkBrk7NDLkvMQw+IVNNfhqi4S3vTeCUkwZLgr
	 1X+4IHAs7TXYinT1FzlteUbkZ6esPdmO9APv7QuNGBrEFoXbN2Ac9XaaVmkfFxdAo4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SSJIUPWbmRE/UUEblRlG2sDuxZsqZSqwzs9HgrM1FDg=;
	b=wDrPJZ1wK3kM+PLXaU49sMa7+p6eVj8Sd8j3atGx8QKJA/tDMGRPp9++HVtPdTCWkVpr
	 6IBlSUVRtXgo3aRx82BhPUli1xZDyjBMAD/92LwEGQ0z4FFyR3ijMEpOHoAgLEvBF7HXV
	 TzeK3hV+NExsS1N0i6LACWcjp6lDnOrsBeuyZJWaPoKckI0RYI4lWNp24Xwpilz3iUh1f
	 IJ7qqtB/LSDzOdx9ODSKmO1DwyD0c46I6w7jdtMXJML29lgH38Lqc8Dbwj+z/zAv49YkZ
	 DVtILaAbLL8t3gRJdh5/i5jOuYToZu2Zwbewl9kAtw22d0nfZ5N1MMo1XZ5QEn9Z6FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RJiR1sH;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD50B606A684
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 04:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD50B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RJiR1sH
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f8418cf993so21983175ad.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 20:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798690350; x=1799295150; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SSJIUPWbmRE/UUEblRlG2sDuxZsqZSqwzs9HgrM1FDg=;
        b=0RJiR1sHvWV5QeUj/VKEBC/Mfc4EHCcwt7oz8Ljl8/LWZf0LTADCH82jeQU9vVnjz/
         bASUFT5l3CQMWaAlSnB6tOczU2KqWEmza+AkUbeqbcXD7P80t5fTsOeAxYmdmhNKLpU4
         3joDHEnl3Bg/33jj3Lrb1QwcrNzuyeLdXU1NOx4lJyiOEJAbUmiFKdFqYzN+VW3uAp1Z
         imXUC/vypoqnot7KHFBFtAZQli5YkrFB2jmT57mnoY4Y5BFnlFJFowldjfr2by0ghqDk
         ACRWrybXlkG4mV6T0hXzzyDA6AbHIRy3E8ElyvMYRY92MI+j0PzVCBW6Id4s0Gam2yjv
         Al6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690350; x=1799295150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SSJIUPWbmRE/UUEblRlG2sDuxZsqZSqwzs9HgrM1FDg=;
        b=hgmtwnPiqpVnqLBLzwW3fPNuD2Qe63iZXkwptiG6SqKhLE2k6tx+y3FMMYPp9hBdyE
         oU2ab+rAflu78FsfjFqTjjZZsM5rs7euqhjUXJlUFf08jOGgMGlyfoylKWwn5XwISgiW
         aB2v3HWUJ6crUvVlbYjsZfnSJ4IkHFAz3RhoLnZsTDm3C9gL8UWsQlR+RtROZlH01IzD
         IMVZtOS6hCYNFsCBUjrYqHWTIrCCSVNvyNc8xNovn7MD3DpyrxBuIUL8glR4xaF3Tue3
         F1qnyiX/BGll2BKOBabICQzXLHsswjrjX5D7+9Qvx3RRj2RYNNZsUbzEJ9TeqTPtjiht
         27Zw==
X-Forwarded-Encrypted: i=1; AL+hErEYh6TlX9o1EQZtNvYmOOjC4iVE7edTkDVX+H/abFAKZc/QQJn4DFSM6cOoJHpM6cQsUx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+mZzfRVnvTqZoZ5A5LIjyYDASxJqoDSVRX771vPhM2qhv+BXm
	xeNa0v+PiWPtKL/aUYZZcDoYx8EbK+XN+/nwIh9uRG987apcgr6TpcKk
X-Gm-Gg: AZFdTZeN1cdYRP1wXW2Rc208/+USYl3qBDAXpXrsqUdp1NMcTmXFhNYYk53o2WyZFuz
	9ZVRzImVjFf34REcKQKlQcHCySUOrPwHsPH2xcSlvd+EBRGWYhjhU+8CiqvpRad01TCAHQ6/MLe
	cDum+UQjy2t/vXRFpKRNLwuwVjoyoz+3iXqMU4z1NW4YMKtKgaLX3gUIUR6lxszmYweFOzmyKmU
	jSjk1VEeDUVo/nyFNyg3aB7a0zfrMpKYGhxMpauKi7Gb+1SU7qWihKNT1zCITozcJS0wrD4buqU
	vU6yJYQdzHLC88+AvY2TYsXRvhKb09xPFmvPZEAMbFFBi1QhyU/SXMZtLUJZzvJq3G/KhmO8O4b
	KraUKnQToMZ92x2kVwu8AYlNaEkT/FhRxPZpf5OfiSVLeEdIbZ4ncahoLePtV8Tb3883i97vRe0
	KfxhgjqK5IjIefXlPV1i15U/s5tCrMUYTZw+22vvTdpoaMpQP3mJYFhmrX2Lddf1qOBbx7ALHcf
	CkarM3+TC5DO02vZOW9JKst6Uebf33jQtGfSiTs8sX+52h/7PY3Xk2/FjsaDA/wa8VaLm/3GmPX
	cjBM8rLuCV+5PwB+KmQYLlCFy0wR/WoKcMrteL+6zL9kDy5BO8Hh90x7KhCsahTA
X-Received: by 2002:a17:903:1cb:b0:2f8:95bf:cac7 with SMTP id d9443c01a7336-2f895bfcf73mr9571955ad.50.1798690349919;
        Wed, 30 Dec 2026 20:12:29 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72aa4b2aesm217437195ad.36.2026.12.30.20.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:12:29 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for Ethernet devices
Date: Thu, 31 Dec 2026 13:12:22 +0900
Message-ID: <20261231041222.1193-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <c23ea81a-e34d-4934-b495-ca90ca5af7ac@lunn.ch>
References: <c23ea81a-e34d-4934-b495-ca90ca5af7ac@lunn.ch>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 31, 2026 at 01:03:21AM +0100, Andrew Lunn wrote:
> Where did such a packet come from?
> Is such a packet legitimate?

From a device without Ethernet header, for example a tun device or an
ip6gre tunnel. It is legitimate there, an IP packet simply starts with
the IP header. So that device can't drop it. The packet only becomes
wrong when it is moved to an Ethernet device.

> When a tunnel decapsulates the packet, does the decapsulated
> packet have a sensible number of bytes? etc.

For the devices that carry Ethernet frames, yes. I sent frames of 1 to
40 bytes into tap, vxlan, geneve, gretap, ip6gretap and L2TP, and all of
them drop everything that is shorter than an Ethernet header.

nft fwd, nft dup and mirred also put packets into an Ethernet device,
but they don't validate them. bpf_redirect() does it at that point.

> But it makes no sense to mirror an L3 device to an L2 device.

I agree, unless vlan push_eth adds a header first. Then the check can be
simpler than what I wrote: always drop the packet, and don't add an empty
header on ingress. I tried it, as a test only, it is about 30 lines.

It would break [1] and [2] from my last mail. They redirect from tun to
the ingress of eth0 and of lo, and today that works, because IP only
looks at the network header.

Is that OK for you and Jamal, or do these two have to keep working?

> It would make sense to pass a PPPoE
> packet to a qdisc, because it has an ethernet header, and the qdisc
> just processes it as normal.

Yes, that works. When I redirect the Ethernet device below ppp0 to ifb,
the qdisc gets the whole frame, and fq_codel still finds the flows behind
the PPPoE header. sqm-scripts on pppoe-wan redirects ppp0 itself, without
the header. ifb only queues the packet and gives it back, so both are
fine there and ifb doesn't need the check.

Thanks,
Minjun
