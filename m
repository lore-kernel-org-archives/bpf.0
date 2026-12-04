Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400925;
	b=kNnknaM5my/Yn3eTB73ezBERRYTvXS+2x6eSC3Uab4xZ59HxyqE1dH3jyUabbrj6ce69
	 ScSjS7KRTCykq2eSJJD1uyfRASy1e7at3mRxGB+9iC1vO+vrfOMbvYnv+/4WX1tAIoLmH
	 fPBF8Z4QS2RgSf5/vBYAJKMb1qKjp8KURnqWr1g9Q+VqecLQK1IUnh8vC5yvhzmf5um0r
	 9uCWisZQ3XDbAV5dh19v4O3vbDEYQtsGJzPKRd/OSpx+U2DZ+TsP4qGEnJY2NM9GTt7OE
	 M0WslIVxz1TJPUqczCDOq/7Xy+xknz1sVE2VdhL/To/UTY2Zt86rRVrilqOxjalGD6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z3RyWOZKScE2kBNw1ToiRBWTeQjP5GuwVdbJYV+c2mo=;
	b=qY/PIftjMLvLRRGgTKUSAqAIsvMLtUml42HswRy053i007gqHjwJ1t8h4gH05u4xsn3f
	 PKawYWxvi1Oc5N2DhEel4tAe5ly7jC61sBzej8vpwm0pwchDoMX2n0MctCmx+g7QYGjMT
	 OkI6DQjFPj5/mbQz0AXBigqkD6CFPoHPXI2hNjETgo2jkkhqZ0n5d3jZXmRgtFXlWAgy9
	 iYLrPsu8RS2HfFM4Dsr6NtBHiWvpXDC+ck3NWLKKl0w6Yh0IBjrTmdY+yH7o9ZRhRNRnL
	 PC/JyxSLySkt3XVeLw4rgQ3KhU7Lk3+ty0wwlJMPRsUmMDdfs6OvzUCtCn2SMdAHB/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7a1jE7n;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D85606A32F
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 16:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D85606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7a1jE7n
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387609bc451so26089eec.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 08:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400924; x=1797005724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z3RyWOZKScE2kBNw1ToiRBWTeQjP5GuwVdbJYV+c2mo=;
        b=U7a1jE7nIOi1Dedb2fP9ppZiEMLbTsfHQEbK4iIYrY5FqY/SqGRzDewM34qw4zfwrN
         /rbs7wqiFywsA7Kzr/jc1Y3XR68xzPj1ly9xZGypFYuyRZACGbSquqfOKVM7iKM8fahZ
         kI5v0fZgiUXNoZNHapyAMEwYQ9g+d0slXLhVANTdgIxXw4i4P3/EU8uRK54Nnjr4/riA
         l298hdLnrdZ3foeQBrZCWeRDf98QvSgG5xVtHGSStnGgdcHPlu2QMEpra11gmUmt6Kz5
         hO06Ued3XRShDzl34jKo3FC2HKOVF2zll207b0zEIo7QgcaKoWSAY4YzKMY3nnLKnryA
         /HtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400924; x=1797005724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z3RyWOZKScE2kBNw1ToiRBWTeQjP5GuwVdbJYV+c2mo=;
        b=q+6tle0b/qNpKP07L+CwkGNRkfuzKa1my+jICcCgomyhxuYQV24ZmYdq6HtdJSmISY
         bGvaNERfziq+An9bBLn7aFz72Rv/ue314GzUYI5MXfqK4lmo/7Du5BkLAUW3oHRx5IyJ
         JUhI8jJLQFlm01wN7auas8oLXcw/oS6qdkafV4L6mLKFU2jrM9KBcEqPMFusi4pjlqOk
         6xEp+5nMbEp2QJZ6Lt4I9P1aBEE1IOQo/THDV73YdqWCIN8t35NcJCHTnz2VJst/b+FE
         u5ACIpPpad+TfxBWp5Mp6SKmVSsH4fJ26NOcSQZN0AipPxuyjQSR99xnShNbP7+IvmpD
         331Q==
X-Forwarded-Encrypted: i=1; AL+hErEBPIevmdUWZR8WklkCeWSnnNNXIbDpqgNbHjK0NjETEM8S0iPZdQGbjKR/LEu7a4kL3zc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNNXyriNPnWkjKl7lJ/rwAPjp/P2MYD4iXTPMlOM6/xN+fCIjq
	hqEjKJi5hs1m76fvHAncfNe+yCak4CFPuoVwhXqfz2IlP0zR4oSQyZb1
X-Gm-Gg: AZFdTZe8D74U/eg6GhC/0XRCxMW1N1Q+l7ot6tEvX99auVrCHV70Jha/Ih4x7aR9sTq
	ech3c7AJpLO4BPjPgkLqW5ps0p5gjV6LSe+wO64vkl3Dyq7KrTBBIs7CKcqvmDiGxR5hV1Zce7t
	9BdRLyYPLUUb7+5VUqhBJCVkhZNaV2yFvi0MJEGSIFejn+b1IE6wMbO1H6fJtuIJ+S7lz2xVU4B
	h7JLInRxdmA/xMhh8myMiImwqO8PzzlTSM6bFFGoggBZjHCutV3eN4DFCdCgWTPkDEpBxf2rrFs
	jT6cMzDcz4cFdsc3E4z+q56jBfE4FfvVzK3acO2qbKIJ0btRROYZEXA/UbSlR92KisH6UQ3NxUn
	uxhOHrQYwPqkquhqmz0AEAct5Y689PpztcHTVvf/7yJhKBPSB7tFtJCVw9pN+JrFxzLNb40f8j7
	dJZbwJtEyAVk8xJ/uPmRtjZAzexX5IljaQLfqrDb80o2SMhwoAPuGcrqfbEGnW8IOL0N6bikSvS
	D0fd2wrr3xeUgDc2mi+hxmZ44fQV42VFav6uTxhUP/gA6+0EIDQWEjqpkrKu5+vUbRub1VGzuBj
	BVGz3qMxsrnRRLyOXv0w7bOdxevdN/DM2oDBlUUO9/Npo4yu2ugUbW3xQ2uqoENN1fuy
X-Received: by 2002:a05:7300:c00d:20b0:385:7045:1736 with SMTP id 5a478bee46e88-38742da913cmr5610275eec.19.1796400923668;
        Fri, 04 Dec 2026 08:15:23 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm14258769eec.18.2026.12.04.08.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:15:23 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Shuah Khan <shuah@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>,
	Hui Su <sh_def@163.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.5 1/2] sched_ext: idle: Don't stack a sync wakee behind a higher-class task
Date: Fri,  4 Dec 2026 16:15:15 +0000
Message-ID: <20261204161515.598479-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axLiLhjAB9KwpVjp@gpd4>
References: <20261120-scx-fix75-v1-1-254f782ff9b0@gmail.com> <axJk5TQEcU73dz8O@gpd4> <20261204122324.579433-1-hang.zhengyang1010@gmail.com> <axLiLhjAB9KwpVjp@gpd4>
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

Hi Andrea,

Thanks for the explanation! I'll drop the patch then.

Best,
Hang
