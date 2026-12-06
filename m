Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592272;
	b=IO1x2NF7p3ZpWcWjK00Fj4dk1WsG3r2IZqu35H4M1m00JwV4AgKPULs2YOASsgZch99k
	 EcSvCxxREJvQd0KryjI8wJOjQdz+wAQEBbsD3aHE9m88b1iMzpkySQCQrG3uY4nPqwTn4
	 bz1af5VrG8FOHGI45rBKscsrHzhJEaHytm9d12hXJHLvhzyPcB0DsxM756JaZu+2YlL8N
	 d3gM4ULny9sXvFSuVAJtuO8j/J/ogRjHN9DOMj8s6SOyT0lTFTAY2U/h2xRvvxZG85VIo
	 SBB/Ro8O0CuDZMejCu3WWHOxAQZXFVii1gfHTZzhSY/MCiZfYH9JN+Z7/pse72sg4lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592272;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oYyVYyr4AOtTSPlpBcGisAU5ji4IwiFrpYV9xup2kp0=;
	b=Gdamqga0WunD2M4rJJdvBPNZstBHG/4VkUutcSOuLF7+qBrWlqqwDop77y7KPQsW+3O+
	 ga8y+/gROL5bLANbsBCrWHicacakxP7SaTp7wglQ+BfxZjl2Gfr55kd2cXklM5o1fGceH
	 oest+NPj+a04ZWyolqJMKD+jKpK3X2ljSy0d++ZPDuMQmTHAkCiqwhEGGoPYUM0ePK50W
	 kuxElHJWpbBgOoGlOHtfU4TvTFIvqW7J7m3IGCzMQVmp+Nek6kYEx6JblJvq3nUck8e86
	 rtiUkBt7xyVIZKSgUD8Ef1CxsLJOB0pzgj/QXlU0Zdi4JLKNND+kxuBcNovP14+i+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcgefcAQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C219606A322;
	Sun,  6 Dec 2026 21:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcgefcAQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5A9F1F00A12;
	Sun,  6 Dec 2026 21:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592271;
	bh=oYyVYyr4AOtTSPlpBcGisAU5ji4IwiFrpYV9xup2kp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PcgefcAQztzMEBCB6NHIXtcr6WnX/IIaiq7GwaG4dAuhicVmxmDAKt/c8SPHNDMYS
	 ofGZ2FORuD04TGAOu6xdQ6zlbe5KkcEaFj213gKJOU1iSPGFSjYO2K0LqtTO84C0AJ
	 qYtn9tXCH2Dkqnb/8XZi1v/yonUkQQTxn/9u9osuHRZgT2HK6eMyINXH2hB42pgsDD
	 VSSo96W0ex809dPwFhxSwR6ggvOLvy6xy6mSV344zDz+C79z31HJg+jH/yEAckuClz
	 sE2x8OAACytAO2VTJSsGcZqyHucCaGSxz2fglLD4OliqXTYissQv6uMJ1u+lFeG45z
	 1u42R1eSGWwdA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Kaitao Cheng <chengkaitao@kylinos.cn>,
	Kaitao Cheng <kaitao.cheng@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	bpf@vger.kernel.org,
	Zhenwen Liang <zhenwenliang@google.com>
Subject: Re: Request to backport cb339ac61d72 ("bpf: refactor __bpf_list_del to take list node pointer") to 6.18.y and 6.12.y
Date: Sun,  6 Dec 2026 16:24:08 -0500
Message-ID: <2026-12-06-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205185145.681529-1-zhenwenliang@google.com>
References: <20261205185145.681529-1-zhenwenliang@google.com>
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

> Please consider backporting this upstream commit to 6.18.y and 6.12.y:
>
>   cb339ac61d72 ("bpf: refactor __bpf_list_del to take list node pointer")

Ugh, why do we need it?

-- 
Thanks,
Sasha
