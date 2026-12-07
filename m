Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645312;
	b=INOpbXUfVBE7J7uqoysLLK+rJHPedRn3fw144Pz36IAHVSzoq5SsJ/u5vvuO0A7oXQSZ
	 NAs+d4Mj02jC9ncHW5RFZpw9Lq7Y5YWRE1W6jy4Va1k56/sPUPXK6ccI3eMIP4ttSe4O5
	 JeYyM8BdGUY0878QLwqoJuC2CyXzKz0jd81hthVCZ2Ug3FemxHF1xjCXg/sfq5j5MP22N
	 tFLwM+klWOoVzULfv7lXK+RnVg9bcqzv5LVJQKDGxVjV393VaMiR0zgF/IDl5dAnaZWBp
	 0y23Di8KFdTVREvmrJ7zC2TwdpGQNewjF1g2lV4Zbk8V6rV1OZcDfNtHR3c0akjIyLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645312;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=XT4gn2E0QohkQa55WIj4mO+Hg0mU/1d/fkHQzxMK+ecLI1NVMh3HaUSNqVbSSDT4ZW7x
	 iVlWy1MVtU5eI6rAA+aqtFxJcSpSYJ8qYvpmb6lR4Mr6VD7aun1SQQDwOpiU7ppNV3JxB
	 9RolpDluKrarjUrW3KzwFRKhF+eIgyAvayfQnoyyspVqInA6g0yf17tsjjKH5DJfW3R+y
	 Iw5NUHDzol2HlB98cUbcyG/O/ZskobEZbwjJE1lbywOfppQOksxS0Wp3CiuN3n8aGmFOV
	 sbmTZJmaWRGoi7pRVwHMTGAP7okqM/CjmdUCu81d7+UTkURF+ia9O4+9fdaAsOk2Ffg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkBMxin6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F8F606A31D;
	Mon,  7 Dec 2026 12:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkBMxin6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BEE01F00936;
	Mon,  7 Dec 2026 12:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645312;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TkBMxin6Zq1wJEPqGd/vv0rZpsOMcmpO9tofLLsyZPBrLQ7Tp9urLyY5993tkg4Do
	 2ypQP9KQevhI5vlMUk2r1xY2e0eFhwOxxUnBdWblIdjNKeALZXkl22gOrrA24Pl07e
	 cu9846pyqfHcKAL7T85gRNk5WOEIgjBdIzqErjbWbg24Knis3t/Rk4+ffC7DTz5quZ
	 rKxEAgoCyImxKmghBf+ZZUOS7uui3Y/BWwBxBFkbCQJe4JQdHRM15M3UvF3ju9iPbs
	 irY3Ka+IfST7snqRaS2h2SImdKJtJYuw8wcSIa+0DiHYKi0AgRmuioQ49qlNRiumKF
	 B06lY+8jmNYhQ==
From: netdev-bot+sinfo@kernel.org
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Ong Boon Leong <boon.leong.ong@intel.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: 
 Re: [PATCH net] net: stmmac: reject XDP TX frames exceeding descriptor limits
Date: Mon, 07 Dec 2026 12:08:30 +0000
Message-ID: <179664531075.3307.18436633638051675762@kernel.org>
In-Reply-To:
 <20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com>
References:
 <20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
