Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173237;
	b=QV5WGyKXQhTiDxNqpBV1+sNnjS605pFfLDi7m8qtsixh0O1VxYZou3EKzaoy0WYc3RIG
	 D6TVAeNe3KHE0CERBos8RQAEfWIsRiwMpGhzlWA4O2jSv+p6MNckIcw0R2hJRCytfroMH
	 aElxnZ5q+KdgnoX33KzUSFQl9Yg1cCplRRdOo/iIXlBcWytaFG+kr72d3aiF9O/IgNQVh
	 alXsqH/dYdw7+Du1osh0rHJDv/U4xcaS+Q9xYp2Ed6J0aHtntAqHWNvpicwN2T34boMNO
	 oPpKpsFcEfqkf+AYlKEDsYcjzZ0uPlT3p52e6uE9pfyEE8IR0v9PmgHtNfBXJYBtLsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=vKyUNmaglNBDmPnxYRLoaVhnFUjA39VVWNMZDXWxWuI=;
	b=L6Sq0RjTdzQZEpJyJ0kdc+TUHK/fQUVidlFjec3xnmfjwYhiC0A1iDeHTniYb4AebxAb
	 nibqAg+o0vTKAhFqHmTPLle7AFGJZ6FwYYP1P8AE2nzXC55Ud67fo8bPjyGfEOLiSIiaV
	 HoV+NhQSO5w8v6iGq1IugntrlrgKBSl4NnT5NcQt5piBPm/h6oWOEVpCm7Wc2wyyL5Ksf
	 tONWhUGaclnxq9FmBT82LQrQsq05fEomilh6t/9Q8Ne9K2xx9MBJ2qH+22rE92I5hR8QW
	 oG4YMnXzaorK4QPoz1Yz/FpBheWhylGFYNcZUl8ns1DFsZsFGbfk06F6itVAy7HLcPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btfuIHn6;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34670606A327
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 01:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34670606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btfuIHn6
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1749528a91.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 17:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173236; x=1796778036; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vKyUNmaglNBDmPnxYRLoaVhnFUjA39VVWNMZDXWxWuI=;
        b=btfuIHn6FFLAeM8PXBZZYv7uhDkoo5W01Spya9vhvpW7z10w1Tvb1xiwJzgWBQm2LB
         h8uDM8Hq+21rW/szs7P4Ea51N/dn7M1EwimTIkR9BPpzgifi8JcQwQD1X9UP32CJKQ8B
         uCE+f3OGqUIp1IvDOBN9bP6BH+RtDzWlT5WaG66dq+KMD/HiDsWUZ7InIOGANrPnP6B4
         uSWRVM3ENVVXpH6uP3K897fOCBbGL5vlB13578bMVHf5Z+LYxNpscVKV7PAqIKy+3z1x
         nPCDHC3QBLAwyCfxblfR+dVKf6VJp28d2129p8Kbs2KgcXcHEYqtZhEA5nCMWWkAgQXV
         Xr7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173236; x=1796778036;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKyUNmaglNBDmPnxYRLoaVhnFUjA39VVWNMZDXWxWuI=;
        b=D2gE3S220vIvN3yMtYVcBvu3SJnJyY6LfehSeeP5dGxyQxPDaOq7H/1fD8jCRlclCv
         0ofApAIEVaRBAT0dsNTfpC8SPxOBeWKwWJOLUE20GnFm3RWpHj/HkNebRMF1nc+2su75
         kaDok3re0+86jwe26FpCR7Xky319tUXNuVFF5Q0MYcTtlQ0EkWTnLkA/q3CdlgsuwIrv
         Hs6ajy8ypkBnAEWLVK8lV5HwnOaJyh29W3V8OdhrU9kpWSs8vnHVwzsExl+R4BuwrfW3
         rUkdhvc7q0gaZAjhTKGE9TSkz/0mwp2Oa177cI1GYfQUph5VmT3+h181gQXvUrqbFWVc
         5Uiw==
X-Forwarded-Encrypted: i=1; AL+hErFcjdfnGeoOroBAfIxTWxICVSa16YxNbRoRO/O6FZUD9oCEo1XxfO51Jnauw2/Rbu7WInY=@vger.kernel.org
X-Gm-Message-State: APuU4Z++u4hcziFmQxCYuqNOUtN19BlfldmX6UE/IlzbmCHWgg/mgEjR
	xCK2CIg/YbIee+5SEAut7D/TlKAfIJDc2EjEDqq3CBS0f7TDoZMWHqyD
X-Gm-Gg: AZFdTZeRVJV61NrZLCYXodTXcFoGcSAUJDzmYo58cnKXYCeQkndR9NwAEOyrh5jGZjn
	5moBd9cLpNgTjWiXoFrVChinHUSBEKLUMF+0dGveJLKKdaLCFr//gdlHYmdVxXElNSjoAK6NKM2
	SYjgIk/HI04MRhFx2fDmV0jyZ1sb8iL8Ok9aybOvHm83BPCWAZkGX3IMhzUTzSnE4BALUV4cBRx
	b80DhACo+06EZETD/HWhqaGIy3hxH+hqaELBzhg8/WiAVQTV7nJQqLBZJ7KQIM8yVfRnocJ0SBj
	BozivZRv7hq6LrXAwgeUh1u9fT/zhRbHg6E9QMkRpU+MZI6+hgk2765rhUaDqGzh4RSawThVfBb
	Ilzix+IVK+wHLUvjpZgJyEz9JuVIkDyJItV4WNrWBjOtrm3wooa04RgpU/EqZdYIuTTqWIziRZk
	TTvzaEjj9bfmblDd0/Cw4G7/MlQgQWBeJMhyFvUUU8KqhwBCEHddLxP38khM+MXtlrAE7WSTC1J
	xaEgq/FCwfjXXVtTVuWwRK7ujAQaIqlSW0wLYSI47a9KLNN3y7yfTayVf7g5luW6TQBLQrVSSr4
	H7B3TKvHF9x26kzwwuE1hI8QNTTTG+yEFUzeAai6YfcdHTUN+wyph6iyAeAXRX7gWIJXcy5LDkE
	cDkMruDn9QPs3Ylxvv88sEiiKUjZC9rrVAw==
X-Received: by 2002:a17:90b:3f0f:b0:3a0:b312:1fbe with SMTP id 98e67ed59e1d1-3b41c9006d4mr54295752a91.23.1796173235997;
        Tue, 01 Dec 2026 17:00:35 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7d36bcsm27026545a91.3.2026.12.01.17.00.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 17:00:35 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 01:00:35 +0000
Message-Id: <DN9U9SW75S1I.2VWPZ7BD0SWM4@gmail.com>
Cc: <stable@vger.kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, "Ingo Molnar" <mingo@kernel.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, <linux-mm@kvack.org>, <bpf@vger.kernel.org>,
 "Sashiko" <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/maccess: Check nmi_uaccess_okay() in user nofault
 helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "David Hildenbrand"
 <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Andrew Morton"
 <akpm@linux-foundation.org>
In-Reply-To: <20261201211926.3463573-1-jthoughton@google.com>
References: <20261201211926.3463573-1-jthoughton@google.com>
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

On Tue, Dec 01, 2026 at 01:19 PM James Houghton <jthoughton@google.com> wrote:
> Unlike copy_from_user_nofault(), which checks nmi_uaccess_okay() before
> accessing user memory, copy_to_user_nofault(), strncpy_from_user_nofault(),
> and strnlen_user_nofault() do not.

Acked-by: Alexei Starovoitov <ast@kernel.org>
