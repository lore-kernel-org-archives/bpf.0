Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387016;
	b=I5OfYbXwW02X07Ec+TWgz/7jHimnA+4aNyZf167sksJlZcFccqInWaKxR07KM/3ezT7J
	 elQZy5Rklmk/dSelQ0cWE+rKPqeJjL/2M/X5nN+jzrZfmW7JP0rXbF0WAG5J1hcPvuIKC
	 2F+jwoZ0I8MlaHYnKvLF5PRbNVqdLjCljX52ApkXQRUPyjIx1MIY4YK/1oY66ThDnFCxh
	 6fKw6XtAFa9u6/zqH/WmdQA6vf/9LjHwWBc1xKPLifaw1fPASGUEQ2W3MzLq1kjAVe6Zy
	 Zp2g5zVxMvjzVqVfTTrFncI9/EqZFMNV+E65P4QDiAyedcAdrMTjRjsR9jjyONYFZFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rHLlOahHvweBkVnR8R4ZcNNcioGtHUgx9Zj4SUp+LEA=;
	b=tpBNdLKbJVFk4pFpWsnqsHmn8ZlCJDy7USONzD+sA4L/ht1HTQgOxEbxXhse+qtXBt2R
	 o7IpNU3JM7hnDF+3M73Zhc9HiGWHQRF4FQgHBUc5TEgs0UcKbE/BHroAcdl7bTI93/5Cv
	 oW32FrxnqKXy9lnwZwimQgjB4sRL6sauP534LFM7pWZT5jjx0jsTHZPG91dJGdStkLFHP
	 R8oyVQHRymsLMl87SGiTzc2lMG6+Cz1LOQhJPP1UR342M6Qhp6wRzFLxBBFP4I+5Y70RF
	 ZjmLzaNRoVZAIBDGVmU6XCsfBoRZhWBVZ+MLfjN7U4XBw1L6vqRJL0As0oWwRGTo9og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wljG/pOd";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC530606A330
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 12:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC530606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wljG/pOd
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1477693c88.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 04:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387015; x=1796991815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHLlOahHvweBkVnR8R4ZcNNcioGtHUgx9Zj4SUp+LEA=;
        b=wljG/pOdHfMrAIVpb2yO4VaRzxyf5R8LRk7hBj9KcXjdt5mcePRQZmg8VNj1GLEAjF
         ATBoX+IAAjyansHjaMx7TLdEER/mICG+nNWLk1ijm6c2HoRrsK7whI+tgWArfQ+BR5h3
         TdzxpeOgLA5Kp5T2VNTyIqZRBCTyLf+bYWqg6EeJ+/upmvl1NBpR3u28hyif3T1Eleo7
         MqRbAqDXx2n+lHALf9rgRdF3Y/4eKst49wjacmGq7xkLi4RbbKNcFfxgDdEGgvlypiuc
         +2cUF0lo9Hljo/3wOgcYsuh+pSEezmy1y/QXo0vOjOpa0ah2HaXyJsAV6hlHNr809Cjb
         tFeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387015; x=1796991815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rHLlOahHvweBkVnR8R4ZcNNcioGtHUgx9Zj4SUp+LEA=;
        b=h4lyQlE+rXADTfXFEbtCO0jWbf5fRH+sL6qCk8pV546FZMy4pGjAgpp67id/SftvgE
         Bdo1RADJShX9G0BC5hlQqYHpQRx/3h6BgKTHAnUSV3cT7RJ3rtVCu3blZBhnmJ1BnX52
         WJs9ycTsVwSGFa8e74+PLajyWgsHMqjkIYgB76Lq1lc6QD3TYeqaBcZhP2Uqb+nxDku/
         Xq/q3dl1jdRfS6PLyJFDNPgQl0h9yj4ZHP0zetUkR66Xn86avJDn9VktkN8P92N12ygJ
         uCFs+O2LAWf1ZC5w3rbxxy97pV0RQpwTW7ajPUu2Rw/wscgRoy9RjSBFX7fyTN17+6Jp
         QzQQ==
X-Forwarded-Encrypted: i=1; AL+hErH+HRSiB0kZ4aldkz1J+vpFYJFohMyzyEpbsBnAXHORU6D01DheNRnqaNkdZViANc8x23I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kiHfcX8QdkS7xdJhwUoA43zHb0HP+nhp6/7BIg3TGeyaVoaMc
	ki6zjQJc+YOeTi0PAqtm7aK9LY/2Tx+LvJpK93LfSqgw4wmGxVGDnoD7
X-Gm-Gg: AZFdTZexmfxJopGTbuZiuLIX8OXd1rTdbyHckafSxp44ziMWtRMGp6TJCm5x2YBP+3x
	I7p4MnsJcbjI8WEi3wOlzdDvb2aATMkREvYVDAXm72NpHX5KyVrmd66lcvhjMCrJhY98KIou8hX
	Q5cyemggzZOXcI2g9zsbfSR3qvqBMLB4ZhpDM49Y0Cl/a4zdxLd3ZhxjRADyYZJz1t4DtMFmtd4
	LWPUnjeNT5PTojqAfLqcpZKJjUqeV1KU6PqQMAq/NoCEsSgMRbjQc917X9f/e53G8q3HfS1RtYr
	iGmt4QQ6DK/KJhnyzytt1u3Pc3O+nPPmRmAZgBJuoGzHAwNmfFN0SfQCMqhcUhkqo/sNkODJK2k
	Q15wdrmpLNBZtz5uV4DefPg5JTcB8MzwcSL0Eq9Q90jijC8guxYlhxPkxdz59csC8XhFrWQYt7b
	sXc3xQWIXIuQ4NxxxOVAfffW3Nz4a+f1CSjqk8qAFeevjlkeHaesSnXL2HMm1nw5xc5rsNV8dyT
	8X+gm9dOCkgFGjDaGnfWyJMW5RAo5hBDx4K/CQ4tbMrV/drrUWJgU4mgVGDxgRcVpVZWeinmSfc
	SpHtzx+/90gjFJOEC91RSd/4lCQkKBu5IWMYBQcGf/L+thc0J+31GqffSLTxtGvOTg==
X-Received: by 2002:a05:7022:b18a:10b0:1b5:87b6:2906 with SMTP id a92af1059eb24-1b5d70c37eemr1890729c88.13.1796387014633;
        Fri, 04 Dec 2026 04:23:34 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm7336851c88.5.2026.12.04.04.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:23:34 -0800 (PST)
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
Date: Fri,  4 Dec 2026 12:23:24 +0000
Message-ID: <20261204122324.579433-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axJk5TQEcU73dz8O@gpd4>
References: <axJk5TQEcU73dz8O@gpd4>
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

Thanks for the review. I agree that this doesn't fix the root cause,
but I looked at the callers and couldn't find a better fix that would
work upstream. pipe_write() and sock_def_readable() use a sync wakeup on
purpose, so that the reader runs soon, and at that point they can't
know whether the writer keeps running. fair copes with this:
select_idle_sibling() moves the wakee to an idle CPU when the waker's
CPU is busy. The ext shortcut picks the waker's CPU even while other
CPUs are idle, so behind an RT or DL waker, the wakee can wait for the
dl_server for up to about a second.

If you have a solution in mind, or can share the direction, I'm happy
to implement it. Or I can drop the patch if you prefer to keep it as it
is.

Thanks,
Hang
