Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112018;
	b=3bIWqQFhRX4JO74pRO6jGIbhMXQ9oMk26e2QaMEPef13h3x1e1T7Up5SsY4E0C/UjR8T
	 Ag3fEvJMAmwq3nd1DDCySV/+Z/zHSRe+laGkz0lr+L1jnXAuqUCSDj+m+jKWukgoap+h1
	 e+sVVBY5rwRcz9nAZOij/gJupeVYh4ubKQ3G2VxeeTxrTjkMiurMW/WMoplTsdYV9MpV+
	 dZ+uIKRXyprcBhusr0K0j8eRwuyP0g+0EsU50VLgfcv3vKLkqNHuthWkyQg+qJKpzihGx
	 p/aIWZtHalWznebhEz8bX6jf2+JUmVwKuPWs6te42ent2e8fLQVv9awbDPAovNy0cjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112018;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XTD4BDTW2DtzeVICFxwM2jvd37ky4O7ruV58/qKuCtk=;
	b=MjWO+QyU0RQ6IxlU8qaLqZmkuu+1ZV6l4bM1rinrbocsAcWuwj76pfRvWZ6luQ1F2pip
	 9UJZLX3Y6TkFyx2mhrKVYCJvDErlvdCVn2Y01mwFUFt91a1IPZT2iA+MS+7Wmceg0WPcy
	 e1tHASfUhVVgMASzu1noYpo+m7IdpiDjMKq/BHJ4iWX9Ed3mjnVFOg5DJAakisJgbgh5O
	 5fqhUBQF23EFWPkjpm8HKWAYEfgAH5mmkzZ/c2zm+aTnbVpAfwET18EOeoPq8HHXnQnZk
	 SY+EBtLYOGPNuwwk6zgSVNXuVJLpw/htITry5CkvsVcV9+eNpzSfaIjaoNizzenZXyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fc1frgWi;
	arc=none smtp.remote-ip=91.218.175.38
Received: from mta0.migadu.com (out-38.mta0.migadu.com [91.218.175.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39845606A329
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 08:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39845606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fc1frgWi
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XTD4BDTW2DtzeVICFxwM2jvd37ky4O7ruV58/qKuCtk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796112010; v=1; x=1796716810;
 b=fc1frgWipkuIgumZqNE9ryoZcPC2WEbyA+rCpz+tUhLbROFMW/76A/5RfLyERH7UcgSmm2X7
 8KcdOxFcCBBbR4YNmZ0Nm5YyTde8xY9A8DRSbxkgFHFMHcOMFMeLWqQFSqm0cosqZh6VhUew0XH
 8jXKMAwhsKHt0P2I8BL07Rnw=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 70d05477d200617e;
	Tue, 01 Dec 2026 08:00:09 +0000
X-Mizu-Trace-ID: 70d05477d200617e
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: yangtiezhu@loongson.cn
Cc: chenhuacai@kernel.org,
	hengqi.chen@gmail.com,
	loongarch@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/5] LoongArch: BPF: Add support for arena atomics
Date: Tue,  1 Dec 2026 00:00:01 -0800
Message-ID: <20261201080001.263465-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <12faac41-62be-eeb6-5706-7788e0a923d1@loongson.cn>
References: <12faac41-62be-eeb6-5706-7788e0a923d1@loongson.cn>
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

Hi Tiezhu,

On 2026/11/30 17:50, Tiezhu Yang wrote:
> To make this patch easier to review, please split the refactoring
> of the 5 bstrpick.d zero-extensions on src (using the zext flag)
> into a separate preparatory cleanup patch right before this one.
>
> That way, the preparatory patch is a pure no-op refactoring, and
> this patch will focus solely on the arena atomics additions.

Thanks for the review. Will do in v4: a new patch right before this one
moves the five zero-extensions of src behind the zext flag with no
functional changes, and this patch keeps only the arena parts.

Thanks,
George
