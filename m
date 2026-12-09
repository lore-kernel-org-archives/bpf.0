Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785242;
	b=3dLRCwb6XJ/uTIEaQ5ukBXNJ0+Nx5eOov3B7uy/gxp80NsWxryAGAna7d5mSfEUCiYrP
	 rkW5qqNd/THz5ChMshpx3yfOr+Y+sVHUso94vR2NKPlrJFUjA7WIrnOq+aA8c/ooLqMDd
	 7i1JIQJnBOARWUg9qchrXQ/CyQb8OC2c5Jh67/NiMJDxJl3SAa4agIEuf5xqb40INk9+8
	 uUIjyFMzhxb6DfYO6mLCI0FvyVZL20npn9FdJWPQiGJQGOJNbj5sXzbDgWYqzo+e8G6K5
	 0HOSz/AU5KpW7F6TwSpM4MpD3xNKMxuqiDOFo3PS95yjHxzncpWOkxWWjIsdvBF4mSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=VfVmMfyIYGM7DUEELa33BSqOnNebZ1bMx7Zm7XziZYI=;
	b=tHjWmqLhrt2u9KR2xc3IDId5RE8PtcFrR5J7dyvwTlQBu6wkN9eY8B/SiKAq8217dkKz
	 EJYvH9PR9eldupkYbPYvtS+2pbVlxSUrxWHoXuxgyoL84UI1gBgudkyKpW7ZV63r074DM
	 CytdT6YT79lsYvDlRBrOKFI6lPmAWv/jNJXZxAc7nESdk1dto6hve7HfGLstL9/LdABld
	 LuY3rsWFg78vVjMpSEuw7a2qs81GZt3HMETreHDpqiahk5NhXIDjhVzaYCe/a2C1JgR2m
	 9cglZ+H0QPVCpJuWxjJbEeFZ+OKEH83T65r6/pC+Z3k+NBsB/PHmrRFuztY6HofmBtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rP3HdoHP;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDFB606A333
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 03:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDFB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rP3HdoHP
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so308258b3a.2
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 19:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796785241; x=1797390041; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VfVmMfyIYGM7DUEELa33BSqOnNebZ1bMx7Zm7XziZYI=;
        b=rP3HdoHPqra0AbonJ+lv1/Ktp8oTNrqx+cC0odQxYjmXR3k+kuAvXvfv0Rab4rk/r8
         qcchEjk5eWsvD8XtLZQyEszCVvMZ9wt0Cfjy5nijhglNk8EhCOxhBCxJQaS7FN5xVTwm
         0ZSst4MCvIVFG/bWxcMuewVYcBigPlVHj+tVj73xmQPDFP1bkmy9Rl8R8nhIR2vhFXBM
         aheHGra2juxwzy/SUgMcPVDciQuIdcFZOgXZuXBGTAlQtjI25CDOCKjrMQCZtRl2xSWH
         jYkPqKoGsdKzIjJbvK9c1Ti5qDTRbBchIIeRjm0bTSRbU2xCYlvHydTMaJFgblQBvVMV
         742A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785241; x=1797390041;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VfVmMfyIYGM7DUEELa33BSqOnNebZ1bMx7Zm7XziZYI=;
        b=yBup71oXuwHT4Oyo3sIboaqKKyrtX4d9SR/a0vAenqKbp8wvhcYkiC7fUbK/NYG/f6
         mAqPXarI7kDijz92Se8DSyL+h4OtQQgsenXKbg44guLg3ZmG85EUgKfZSiocSopDiUqI
         MF7uGxweqqOP0NAr1vbk/aXtjoFwtNygDcEuVH5hVOFEsiZB8R01XYYF+WFvs3k3TCgG
         HH7bLSdHsycGjMTqMCyPg98f3iYzUurTtkzgz6T6PpS0AjAGtwAgJSVl9uV3H3PwVot4
         +LAPFPAU2ZS3Nff7kLmtYdFYUnEEr9vw+mjn5Kg1WAI8BpDLO2+iznxxppRKiYoH7lz0
         pe+g==
X-Forwarded-Encrypted: i=1; AL+hErEYbxRzoz+hl2XpqRaGIIokU40HBnOfHFg1PizG1c8xg5TN+jvneE5il6cpVuD8AUUlr0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFvn6Yc/GMKFlRVQvxzRDmkCMrRNySOr/7gIyD0wO98irQq0Kr
	wimykZMxkG2woba4NEvvgpKFNRdOYgKqIIzWICngURMSKOaHardnuHx9
X-Gm-Gg: AZFdTZdsGlhEJMac+cTsF2b9tO0LZaNslu8hV9sgqA3wtobFJSsCf9oYaMlh8MutqQk
	f/Iw8Y1VnQv/W++m3KkvpEQnNqibmR5pWN3w2hcap2B1NNIpHg5b5a1Z+xiwC/8YKI8ri6nhA6b
	Pa8wbrR0b7BZC8gqM/SxyIfbxUo2nuB8Hpdv5PkFePtKWJKfx9E68Zd/UcOdlrkuiTaBZe0zQdy
	be5AgSikUFOLvyRY3sypNw/SxQr4s5Rkua2FgtfFj+sQV16+M4H3AAgi9MwPWQSPzLpl0ZXtjs5
	FWm57WppQcmYm7jV7aAvlGgFhaBRoIaKGGhgOYjLJa7d0Zr0+uepaqUXq01f/2/fzEeNWuwJc5/
	Iw3ei6HB/YQ524t8ml9sdzFi/sTOLsI8+EpdSIQ9neOF6WQqcPUEOQ6UkDwmAXp1+ydOc8y21BF
	KBs9CijAFV6kpGaoJva0E1BK7BoiZmxOydU5usNIYCH3QLXFFomNiQhUKjlVtcvTAhcC50y2RV+
	dPmw8+QBzgi5560D7OkfMqZnGIVUiqW6JtdQWqhRmNrCwKldk8sgY+prw+oyxoaMkUEkqtFQ3xM
	2pLCcVe5wFaGGvgT72htB/x+xCXPxBpiINBG9fFGm1r1ZDxtRKizVUPx5H6KqtzLPytBPtI0x02
	5uZhd5L2+VxJiBz+C2XTxovAKUjvoX9zbi0k=
X-Received: by 2002:a17:90b:4e86:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b86f102448mr1904254a91.9.1796785241165;
        Tue, 08 Dec 2026 19:00:41 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b870ade415sm1567752a91.14.2026.12.08.19.00.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 19:00:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 03:00:39 +0000
Message-Id: <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Alice Mikityanska" <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>
Cc: <netdev@vger.kernel.org>, <linux-pci@vger.kernel.org>,
 <iommu@lists.linux.dev>, <torvalds@linux-foundation.org>,
 <gregkh@linuxfoundation.org>, "Jakub Kicinski" <kuba@kernel.org>,
 <bhelgaas@google.com>, <robin.murphy@arm.com>, "Saeed Mahameed"
 <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch" <mbloch@nvidia.com>
In-Reply-To: <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com>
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

On Tue, Dec 08, 2026 at 03:10 AM Alice Mikityanska <alice.kernel@fastmail.im> wrote:
> I see that the error handling in this implementation is different from
> the mainline driver: instead of tearing down partially open resources
> and reverting the "open channels transaction" to the previous set of
> channels, this driver just bails out (and then the BPF-NIC
> infrastructure resets the NIC?). That's an interesting idea, so...

I made it minimal, so the patch series are readable.
It can be anything.

> Ccing more Mellanox folks to open a discussion of pros and cons of each
> approach (maybe the simpler one is worth adopting in the classic driver
> to reduce the bug surface? maybe the simpler one becomes not viable when
> there are more features in the BPF driver?).

networking folks for long time has this philosophy that
change that fails to apply should cleanly restore the state and keep
things working. I recall few debates from the past where some
people argued strongly that it's impossible or very hard to do
while the other side put the foot down and demanded transactional semantics.
I don't think it has to be such a hard line.
Imo the simpler the better.
For C-based NIC the cost of reset is bad, since netdev goes away,
so I can see an argument toward recovery.
For bpf NIC netdev stays, so simplicity wins. imo

> with the guarantee that the traffic will resume. How would it work with
> this simplified init sequence? Does, for example, the admin's attempt to
> change MTU to an unsupported value cause a full driver reset?

No. The core refuses an MTU above max_mtu and doesn't call the driver.
There is a reset only if the card refuses a smaller one. dev->mtu doesn't
change then, so the driver starts again with the old MTU.

> Would the heavier implementation of the classic driver survive within
> the BPF complexity limits? How many features (hardware offloads,
> different RQ modes, XDP, etc.) from the classic driver can be added to
> the BPF driver before it stops passing the verifier?

The verifier was rewritten twice in the last couple months
Most of the limits are gone, including old dreaded 1M insn complexity limit.
I experimented with 250k lines of BPF C that JITs into ~1Mbyte of x86.
You can write pretty much anything you want with bpf arenas.
