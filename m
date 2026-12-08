Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704207;
	b=Je3ID10givX6vMVc3t3K65e6EMoJdKnJulnUaPrXOYq2HFc5AGYI7yKT7rxqnwF4TIwH
	 pxZitY0oELXv7HH2+nUP4Trp3nL0SIJf2quNKec9Q1mUfelxluSPxmeN4Q3rKNJY3fMTe
	 58bxcO/cQ0SI56JnG51g4WGQxe5p6EGhNFZCc+joU3+vhL+9602hKz46gqPndcfL75SgG
	 jC6eRaUxXwCIFVsvvIYLqXcOoaPcQaVNjHrpasjixVFIp1RwWpTr1YX3o4EcoBt9DCU4K
	 ljq3O8smfvJ6SZje1RTmLH/h6hAHw1L1zeLAVg+wBFk8MtHpNum2l9rZIo5OLCzzcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
	b=1MBQr7U2d6c69nInReTOfhWTmTYgD4x2UpjfQRF63KYtLFxY4AiH1WqygjnMuK0/idEp
	 YLkXFxB+qcp9WciFSm1yzOQhVPweEASpVMp7glcESc41AsTWxfqgjd2+WgOqGi45NTzOw
	 nD+vkDyk8+hys1ClSvXFvYHUGdOp3k8l0q4KFk9gd1vsZQUaWvzDpFq7yZYmEgIYG0P/W
	 leccCY3woJbeNqhCgpu6CB7M2sTGXApZuSfjElOeVu6yX9YJMRO6RSf9dtfM2BqO4pxzH
	 GTXd69XTA19UmmiZWh/Upc0LR4bltfxvVPfDgzJDx0zOHf/wjnyXyoZkSzq+2wRGtbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHDEfsSS;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2144606A33F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 04:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2144606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHDEfsSS
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so2641600b3a.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 20:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796704206; x=1797309006; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
        b=zHDEfsSSV99W4CYpjCe9mR9CglzPMSo9UbwbuMXvB4xqN1jqekL3rKKK5u4zOfPOkE
         mgwg90rLs+7IOpeqKUa27ACyWFY4aMCRx/xfI+wUb4hU8scCFsaUEzlU6Q9p2ooja/q+
         lRtCjnNqtdW7j0NtOZy5V2biByjlcCnaaoAfbLB9Wvr36/nnzsF6ln9hVpfouLyCRf+n
         AIQRnPCp+weEPSTTQ5p5VEfpF+f0yPmotDEwiSDIPvrPYH3n/mIJ3sfuTyWGD9INna4e
         lJrPmAv3QTu8RMxLvJykyXaqD/DwgXweb9TMK7aZLLW8QD/xTfJ4th++9+Ol2VmQkP66
         UZpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704206; x=1797309006;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
        b=y+9j/E6xZ4Unqems9B5RXKYSbNwPMp5jqMxy8pwjI+DuSa2bsV7REDsJQ/iY4DVrlk
         Tpz++xAJR5rI58/1vHW8Cg7gNbW9kGde+ta+rNzj8pDyzHo5S4AmR6jeMgtqaVf23Wpx
         tv+Bwy3+tbBB3ZlLHDKP383R1cjUUFTjK+zUBqcQ6GXzPP+Gl75buqfb2coLw7L7Cp1L
         K4rpuIWPwcXgyu6IC9NFQMD8XLmR21lDBf94IRX/PcctyXrQTYuay8xRRuDpeZ/Alz8t
         2xmq2yGcyrRvDhs9aZVNNrr8GqHcbLHj5S2DItbi93bXmZR79NaYfwyM0cAAR91wmjzT
         6sNw==
X-Forwarded-Encrypted: i=1; AL+hErFiMM9Eorpw8d8pkHt3C044VCheRhjMWlSpNV2cHBIxzDdGVCcbNkVOjRB5REBTuanzgcE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XxdfpROMIa+pcYzf3Q7K7IbcrW2QYq19RswQYn94DAa1BC/Pk
	FpUtiDzKwyqVF9XcW9dT8cNfWU4ETgKdEkmNd8NyNTrgcILnNuDOdI1J
X-Gm-Gg: AZFdTZfas+CrWcI3xk3JQEDY7+eEwtbWcS5NoXcixKX9AWRM9u24mRoJQdOGIdZlN8J
	Cg6UTGoWDy48YDqYyUepysVQPapKGCGplH2TKi8v7vnJVpUl7ZdzEAoItqdaxs5d4e+ESgVurRb
	njP867XconRd3DcEVigYFkS5qhpQHP48sD13+ICXI4I6cZ8MmR6oYWHMh+NmLYIGoYuIpe+66PA
	3MpYfhB6Rb2lw5JXVMYkzJq5DtANrgZIbClhdpg1ZcE5Z7l5bzdMa6P1/h6sxnq7zfZL0t3i5vb
	NiujgWHgVXF5ZMfn+a0RURmeg32CynM9cZRGB9ej7IZVzt5X6SiIDCq7k5sW2fJjR/wB8f/SbMt
	1aLUcO+QEvSAZ469+hPN9QrsW5T9LHQi1PZxwNFw2cjWXHrahoz+lAjYSfA8Ue5PVKN2upxGEp1
	NSPkwns7PzXvE4m+++uszZQ1YijJ5e5HtbupmHksrI0lu92u6OF0it+D7PC0pTllPAJkQEdu3mV
	sCXxQy2ksh/ygtg7MjHITCDS9dS8eEQK9xTseNP1IDgddzNWDL8LHWjr9ZjPvQYAlcOndk4aq0j
	qVEGvNbu0VjJe51uMDG/L7qJTDIfQyWWAuoJbWZ9xfqxsAtzYiJhgGVf5RoQCcJjfJYl/YCcerM
	+uGg/rvJUZ/r+IjIWKYEw2WXw5saMUQ7VSIs=
X-Received: by 2002:a05:6a00:929f:b0:8b6:33a:a4ed with SMTP id d2e1a72fcca58-8de2e8bb411mr11881511b3a.55.1796704206036;
        Mon, 07 Dec 2026 20:30:06 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13397305sm7126512b3a.44.2026.12.07.20.30.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:30:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:30:04 +0000
Message-Id: <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "JP Kobryn" <jp.kobryn@linux.dev>, <bpf@vger.kernel.org>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <oleg@redhat.com>, <peterz@infradead.org>,
 <mhiramat@kernel.org>, <jolsa@kernel.org>, <akpm@linux-foundation.org>,
 <liam@infradead.org>, <ljs@kernel.org>, <surenb@google.com>,
 <david@kernel.org>, <vbabka@kernel.org>, <jannh@google.com>,
 <hughd@google.com>, <kees@kernel.org>, <mingo@redhat.com>,
 <tglx@kernel.org>, <x86@kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Martin Kelly"
 <martin.kelly@crowdstrike.com>, "Andrey Grodzovsky"
 <andrey.grodzovsky@crowdstrike.com>
In-Reply-To: <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com> <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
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

On Mon, Dec 07, 2026 at 10:30 AM JP Kobryn <jp.kobryn@linux.dev> wrote:
> Are there any plans or would any help be needed to move this series along?
> I wanted to share that I tested this series as of e34ea5098071 on
> bpf-next/for-next.

Thanks for testing.
I didn't get to v2 yet, and you have the rebase already,
so pls take it over.
Don't care about authorship. Feel free to tweak patches the way you like.

