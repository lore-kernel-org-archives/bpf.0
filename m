Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409065;
	b=RGeUk2k+iH23HmuzooPM/ovtLbVlaZnoXqrqo8WIGpo9HDX8dNBquz99zstA3IEVK8vi
	 fv3eAR31aW6rMNG3JtBxhtErX1rkopQiCyGmfedGD99bStfjkvEs5t/cp2g9fOG3l096r
	 vD8ZwJSUcU4YBGLkL1bdvKDF5egG5wveJCG+FFvjtrx3buNSE221T/wkrI66rzzbH/C6W
	 A5XL3OemrACcEIzCJjr2jos1Sc0RIQe/n0Hczv02lHu253zqFenfZVm+FtB1jbhD1waow
	 eDO4NKBvOnR8Ylm38XkNA3fgFiE1Yupv0xMkqvs287awmBeA6zN9zehimmwmGMxS97Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=P+20PDVfsL8+ScxfktBKX2T1pApa3eARycwbfnmLt3o=;
	b=QRYFz9lIhciV0KSytpkmiXEF+/j02V00x8DYOku6Y5N10QkdLgRgvy0QPUTe5yHbOYZ+
	 4AUHDWmFsWcMInDum+fjbLLfxhuwphI7VuafTJysZpnRv+robTpJgEQE4t7TYC1xm8/ml
	 v+X3fJqs7zpV1w3MT/pxPS/URVIJzhCkPzyXorKfVmePGIqMacU4D4Rtc77GPJAuAaawm
	 02ikYdBSWoa3/EpOQNuXnUETYR5UCusJAHPmTgaEu9mzE0AvKsDreoeMTqoP5yEYkjn04
	 2C33nQBYA+YuXGtkeUCeDO2L9Yo66+UN9Sf7en5ZwQe/rXK8vCPhDFArDBA7qTABh5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2ouiql6;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C56606A32F
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 18:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C56606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2ouiql6
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so595092b3a.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409064; x=1797013864; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P+20PDVfsL8+ScxfktBKX2T1pApa3eARycwbfnmLt3o=;
        b=P2ouiql6WzRoUe/faiItocyqhj4Yz/hkO6OWq3f2msybzjiO1zbrD1AeIYU9khEfrA
         QHrxhPYQNx0bQgs3fphlCsFKg/qCmlANU77n5z/dupvRsAn3xYfNPPxszJ7062Cm1sFX
         6QFoULfcmTAxIiuiSFt6A5p9lHhAWje2kY4RSJ1G03agi6aIg3Jl4mvvbtp0fc9Gey4X
         g+Q9Z94pge6NC0qYMQXO95b7EqMHagjr9Pesx0Sm+ZsL1rgChX9o5WUgvya/VBV1LM82
         9xyYs1eGvYcpCF/cw00UDgzC9QxOmrP3qmu5Jf5t3XTdguXcbhTxRk8zOFQFES+chBQp
         pE4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409064; x=1797013864;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P+20PDVfsL8+ScxfktBKX2T1pApa3eARycwbfnmLt3o=;
        b=0Tg1/G47uexactYBNwsjQJ0DfHUhK3htd295GrCnferkMG8RqIM04x1XR/ndRN0HFE
         k8qe5SDHpe5fIoYiSs6OpRlMR/xRq+GUm8pQ04M6ZpKk+dh12aI9Y1GsUxJ8m+idpULl
         zlF3bTlu6wtwiypRDk/ijSAq/mjgyVb6N1cu6vqBdT9zZfkyFxP+tPMkyuYk0coqpYx4
         iCZfVUmpWzYxQZztBVS+jeOcCvzBp6rn5bOt/YJLbkRQ4PKdqNTq5HC679lAzuScZUhN
         Q8EYptZQPX6dEBm3chyVrEjWeBS+27mKod0DfhjVqrUGQS2v5yGZMVvu8oxMb3rkKjbu
         KxyQ==
X-Gm-Message-State: AB4q+uGEa4UpM8Ys7Way4k/71slOkFiNYDqIIoTFHa45MKEZkAHGJhiB
	H+QLShKdtj46BP0BS/Svp5F/9EOtHEb+7WvXP1R/TcK0xkOgucFFBlJ3
X-Gm-Gg: AZFdTZc+B1s0HTj07KZu9vF3P6yWD76/vtX9XLEekyeXEWFBDlRoIK08JHhpUkH22a5
	g0Ve9DRoo8MI/LX/WvahHlT+dPEn2qtq5ve6gBvErxdwYlMvYYLa2hVYoY8QNbwAJ+yGdoCiR5/
	/O7iWg0vbI7J3jrwMQliUVLVHdG+mA3jwhYbU+Aon2snHyFyNnDwBNalL0Qw+htsDIAvtK4YgAo
	ghDjulgCQFP0crpTWASNVO3d/h4nYKWbukTgBZMwVliFZd+CG60YnshBJDlg8bPTmiPCbLE5Aqq
	n5DNZgXyid2is4+MLesRwXa+J8PGJvLPrOnu4uRYDvEQTmvOOjYsYTgZntFdvZ51Tf68l+Rt1aG
	6u1icr2SAfrnGk67jgeHgHGKZPim44BdB3Fr46lfagrpfjuwwrC8wPkccKyOsPBk2tCeDUYBavZ
	FYHWy83NCzcwr/2bcr+pREf/W0Rzw5nP4ffs9/6+F7Ngp/tmyGAFZtcZh7G9DDrbdYTnjsUY/kM
	RxnlH6o6VtIgK/VxGaiez+ZC28wJRYS0yLDETLQ6ayRLwqgNipVFzs4RnlopZm1NRHri29dMV/M
	LGAbG5katYzzu4qsw1gEbF7yKGXCepUCMMKkXCC+ityH/rgBy9JA/TZbdOkof1JA/x3NmEkV++y
	YlVITg9kosbg0rTydm18VF/axRYFldX/agdGld/hu4Pe8x6Jo6ofr9OU=
X-Received: by 2002:a17:90b:3c04:b0:3b0:9fbf:894c with SMTP id 98e67ed59e1d1-3b5e05d62d1mr2542078a91.17.1796409063870;
        Fri, 04 Dec 2026 10:31:03 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168d3e2fsm75585a91.2.2026.12.04.10.31.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:31:03 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 18:31:02 +0000
Message-Id: <DNC5V6OSW0WI.2U3ZMM1CQDZEN@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Maxim Khmelevskii" <max@linux.ibm.com>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>
Cc: <bpf@vger.kernel.org>, "Ilya Leoshkevich" <iii@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>,
 "Alexander Gordeev" <agordeev@linux.ibm.com>
Subject: Re: [PATCH bpf-next v2] selftests/bpf: Fix flaky refcount asserts
 in map_kptr_race
In-Reply-To: <20261204153138.31801-2-max@linux.ibm.com>
References: <20261204153138.31801-2-max@linux.ibm.com>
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

On Fri, Dec 04, 2026 at 07:31 AM Maxim Khmelevskii <max@linux.ibm.com> wrote:
> bpf_testmod shares objects across tests; prog_test_struct that holds
> cnt.refs.counter is one of them. Refcounter release is deferred behind
> an RCU grace period, so it may still be pending when this test asserts.

It should be fixed already. See
commit 2ad395a38471 ("selftests/bpf: Wait for the last maps of map_kptr
to be freed")

pw-bot: cr
