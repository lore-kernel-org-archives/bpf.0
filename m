Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126875;
	b=mg0ypINO/L2B8wYifBeey3nJA7523gTmp6cGLuAax4kvSmA23cDV72NAXeV2eGPKg3z9
	 wLp2/lEtWIdZE4ICavZlV0Hn+KRplSQZUny0ULAxQUR3wjhF1m7WazjwBGRehId0OvDIG
	 ct3mJeNHFJ6xRBe2hNcrGD7CANEAN06bMMpU3ojGIOdpiSlha7p0vSggu21LlQsHPbkkU
	 6QqUlkCb9UN2f689G92rjGT34QOvCujZfNJ+WArZw7sKnkNSu8Kty6ZGUSmSsFYb3XAH+
	 pYWnHx99FRTeYIkrWGM3hwwGQcpZHLMO13A0eWTO1U6GCSE+DXCGOKOhwkyZ+3IuUYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=BbyOzSrwYICJFCKbA3R8e5bgbj2MrY9tTKuqnSn/a3M=;
	b=FrYmkDY7wK3895VBmW5tXyBx9wyzHtYoH9/9jLddrYeNkkjVwj1/wtqP4gGpshAT70zb
	 wkoDpwfNYmjCw/zE+oxjTG+kZInDFHyr+3RHvdAEpCgOYR6c7Nw49pJtevOEzfz4dRPG7
	 bRR5x4q3p7BicmrD9fXay53Gb+8ER3DSncSWATwhFC2cOWMEDRGJEKi9xjLKzJ3Qr+Cm2
	 gwFJ8COe8wyiz5FdHeAmcdAEyYXcNHcmLxW1JWlIU7DYxc/AJrxrIvbfKAA1WR/IVqkz5
	 e5UuxPz8S7S/2jTZJ2ciqyMJVIzRXKpMP2YGPme9wsF6OIcwTi8g3Y2GCQOsDJPQ8ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahU6SkyX;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3483606A33E
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 01:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3483606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahU6SkyX
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f49818eafcso7063345ad.0
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 17:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126874; x=1797731674; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BbyOzSrwYICJFCKbA3R8e5bgbj2MrY9tTKuqnSn/a3M=;
        b=ahU6SkyX9MEMVveRSa0JZ34N5z7yPN5rnTTEJEnY0Mwv/CdEtOPJx3HHuHTt/PkBs9
         isrPFPdD9YHLrqYmzcS6/nwPjxhmaLq+3pVOZlXv0jiNduw7EeOXKuFwoaRD1K008Frf
         rtYG4ftn41Xwfw1VI0LuTzJrdroXXMpB2gZwjsbdb+a5bG3fxGf8YaR3xpxfzZQGHfaJ
         PiEdlIBbAP6G3nHQPjiXQhTGZYaJMRj6jygAOFf/Yrzh4c1b0zkELCdANQ6iync1tAxh
         8J0xWHtdn4XDMcMf0sr006eiO4i3EOKHPoOKYHnIQI33Ie7AGgg4fWon3b7XNrS+rWwD
         zbKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126874; x=1797731674;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BbyOzSrwYICJFCKbA3R8e5bgbj2MrY9tTKuqnSn/a3M=;
        b=qqZeScunQrDeAHWHnkq/83HnMGuevR8hX8MEExrMOHgEC2QI9pCnFpzah6q5UrjpzN
         T+jOjgXK3ZTsdZDSQ/zV7Wre3QIEOGpIEClhBOidUIv/SUolZyiBzuWTo4AIvjaUYPLd
         gW9VEuasRpNSH19vhZotRTVSJmsXC+kE5EVcdJAWrxLST2UY3WO90CNRhXsFDCJp9mOp
         WdqKVqPpq1qrT7fkP18U4vos5ziclL7xU0p5UxxMtxBsCcIaU+YZI3DfbyKaPWtKZ9dL
         90gnnIpMdPSrigpsR3OIPaxQe/ZPQ6/CwN6QzixlpJhsC83t+RnQbzukWuZOrMFdYsBC
         DfKg==
X-Forwarded-Encrypted: i=1; AL+hErEGHtF7vAo1iW5iSquayvmP5D9SBHIszfbN7IlqpPfwiaAuFo6Mz0xacOFnWlLqBmjtGho=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7JaYU6XbtvOa984kO8bXFadZB3oCohHT12k2wrXVWF2rRzJnE
	u9J5E8QWbopClgUTz7oZwMmLbysQSjLsBDt7rb4fQ3h3vLxm0/3bMW6E
X-Gm-Gg: AZFdTZflSkPWRt9ytCTLXEAJFjzYT6kpGcrffuHpAOote93y+ij3797Y8S3CLr+SNhG
	lfD2bp0uqyMj8msop0OYHvyW1cxO1Dhfrduid7VaptxHYyw809ZRIDtFdfRGuP3cZP3r7eb2512
	9pTyetZX5itWekGU+33wQA2joCmEz1ipbt0gTR4P1TDP/jWjsOZk8LBg2qadkwFNRIsbqTyAMDd
	lnGBf5RHdCleItbxT0hfcapEjvw8/LNLIuS1YlahJK4dqygxO3/tzkaGZB8FzthahZQpeGvMe0k
	mwIoT39A67Fh+j8aKyZ+tXkaxrLimqAtIREvNNAj4gMZmuRs7Z/DVmn61qb1zzFxyJhPiHqXGer
	q340NpSjPd2NUhVqJ8aKFzxiEEzCEMvte5hVm1yvkqYwAC//5VEYG2HzVmGklaDSUHUzAh1NI/5
	5ne2zYiS7Zz/qw+Vn9zmH7qjcVIXlYGzkxciSnSbzEEz1mba5g089LwApIcvP0ichX+A5KAxudQ
	dVwO2z1ehnaBIqjCXMuiwVpydyEldo8ViN9pd+SG+zy/7l3uTFdvwAuLF0mpHCYBKYoLtlFQB9G
	HpdPhjIJPX6VwPYcP1fw9niXhQ+RrWgPtBNXQECTQLh+9O9sXW8v1aG+3MsbTVSpAUY2KsNsQJ9
	SClawkSg7p39C15K/UjnRTIksUzWutYWWBQ==
X-Received: by 2002:a17:90b:3f10:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b8e9d2c08emr1854160a91.2.1797126874104;
        Sat, 12 Dec 2026 17:54:34 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4897a2sm9833947a91.7.2026.12.12.17.54.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 17:54:33 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 01:54:33 +0000
Message-Id: <DNJ8B44JLISI.1RNTU4W4IHU2K@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: "Alice Mikityanska" <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>, "Jakub
 Kicinski" <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 "Saeed Mahameed" <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch"
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <13fa3c06-bc3e-4f40-a228-63e0017bb8c5@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com> <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com> <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch> <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com> <13fa3c06-bc3e-4f40-a228-63e0017bb8c5@lunn.ch>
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

On Sat, Dec 12, 2026 at 08:45 AM Andrew Lunn <andrew@lunn.ch> wrote:
> Which is an interesting area to explore. Are you trading one set of
> bugs for another, or are there less bugs overall? From the users
> perspective, the kernel cancelling a bpf_nic op is a bug, even if it
> does not cause a crash. The MAC stops working.

MAC stops working _for_a_second_, the hosts stays up and TCP conncetions
surive. That's a big difference.
If the bug fires after every restart then yeah,
the MAC is down until a fixed driver is loaded.
A driver in bpf_nic doesn't mean that you can be sloppy in writing drivers.
It prevents attacks on the drivers that developers didn't think about.

> You will need a fuller coverage of the API calls in the MAC driver
> before you can answer that, one that allows you to reconfigure the
> rings, change the MTU, etc, which then gets you into the territory
> where you can see an ENOMEM and need to do a role back.

MTU change is already there. It doesn't reallocate anything,
since rx buffers fit max_mtu.

Ring resize is not in this series to make things minimal as I explained
in the previous email, but since you brought up it again...
I found an example to what I was saying earlier: "It's hard to test"....
i40e allocates the new rings first, as netdev driver philosophy demands...
year for nine years its ENOMEM rollback could free the live tx rings and
panic the kernel. 
Commit 4957f668681a fixed that last month.
And i40e as bpf_nic would have prevented the crash. See?

