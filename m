Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106922;
	b=0jxlrb+vByq9K6xniSXCVe41o3lyqWZUquAyFeGqMRGjZ3jr3dXWLdKZ7eW7/jwqkQIo
	 oUCQeG27xFHiBKlyfNQQsjIV4pU7b+7zmPxheqlKJ863thTRbTTZ6RUNopgTtXvjMMJtW
	 w6mJ7hXpwBEWc47y8UvCqp01NaKGb9cqLDLT9zkJ4fS9t1WdcMUTnxLCm/VScyxdaYnf4
	 cNECTKxYZjF4LXW1FkL1iw0YvqHdJc9J8Gop8tK0NlKOcm0LGboHkn6KpO0FILNoBIfSB
	 ckMsKC2sk4pMMsfofTa6B+QNme6qD3C+EwBGpL0aXqOTM7cokx8boi/mSedqPRJi+/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106922;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8OTAkDTAikCHDe0yD/WkbUHWrDsVm0ZAYeilK9NsgsQ=;
	b=fgRRWb225zMTT9+GcThLemgY2MJuQzO/YsHDMmMibe/2hB6bMaMMOU7T7MTDnPjrh3i1
	 qf5qpkenPU5THHopK+5XzsTs7wN9tcO5XWaj6LVes8+092KIucoQC/ZhWkXemCukNzGoO
	 a31z+9k7uuSMLrTr3GD6/1F4gusLpLphSWwHXKF9UvDf+HDUzYibjer2M9NM5zecawf6u
	 lNB4ZbY2z5sIjMIA+mGftyzLD4UwDcaAVj+DXODvI589CC659uYXfBFZsQGfKocj+C/iw
	 EwLbpEka+KQtmciDLN0la28UiQ+TGOxVjsdjUNT73YlOqS1LxEkaaWomxXX5jxUP6xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aG9jmUH3;
	arc=none smtp.remote-ip=91.218.175.116
Received: from mta0.migadu.com (out-116.mta0.migadu.com [91.218.175.116])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAE3606A333
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 06:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEAE3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aG9jmUH3
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8OTAkDTAikCHDe0yD/WkbUHWrDsVm0ZAYeilK9NsgsQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796106918; v=1; x=1796711718;
 b=aG9jmUH37wFFcSzX2jAWwXOiZC/QxumDu5o7gOGQ67WmiYx1w5aJ9YgVYhLIK48TNUfz0b6T
 pHqZrU9LbbY76CvxSmw00ZvKH1BI/f7iRaxQ/TtDCy+aPcUdI207I5p1+8F2+tgmHtrBACWLz6w
 r59UuW8IIGF84eUNwWvfU9Ak=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ee6bc510102f8f40;
	Tue, 01 Dec 2026 06:35:17 +0000
X-Mizu-Trace-ID: ee6bc510102f8f40
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: alexei.starovoitov@gmail.com
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	emil@etsalapatis.com,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v2] selftests/bpf: Use unsigned loop counter in test_buddy_alloc_free
Date: Mon, 30 Nov 2026 22:35:08 -0800
Message-ID: <20261201063508.51277-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DN93LPR1X2QA.39YLUWPCTW4F1@gmail.com>
References: <DN93LPR1X2QA.39YLUWPCTW4F1@gmail.com>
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

Hi Alexei,

On Tue, Dec 01, 2026 at 04:06 AM Alexei Starovoitov wrote:
> The answer is the same as in June. Pls upgrade clang.

I have upgraded to clang 22, and the build is fine without this patch.
Please drop it.

Thanks,
George
