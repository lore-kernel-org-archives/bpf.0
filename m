Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315490;
	b=pjmKKb7xSLN8hpEx+pWn+8v++gC+hlmypWfqvGsHK97dWpzSTArIqIDJPrf4nzary5CJ
	 QWNe23kwKjX/IsH6bBEJN7J9SoobpBXOH0tCpRdJ++6IxRPV1BvLe6ZuOESG5HAQQzVyE
	 4eE09tDJ14xAUWbv6lTTpO+DPg/a9TcQ0z2k2RADo5ZocOxYSpKu8hXtYu4dQLst68Xok
	 hrSzjoKgicbuzgpv1R4WkBbTDf8U4AYir7x2JhCys5Q8q8wti2D88W6hiF56sYQ1pS5OX
	 9/sb5aOH0hxpll7Jd7m+HxEZ/CnRUlSZJIDQ88wqXuZAM4Ll50L1rPccoWEp2Lg4hiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q21eKboysDF5F9JcVo53AxVio/6DFmJMtB19+fFtyng=;
	b=0TVy8Tsbi0GuXr9XZdgl+u5Z5YMlGjSlabeCukX2mCkv2now7dwNM5SaCiE3KYVS0ubB
	 LvZdFnozL3VIVQUYrf+fTiVEmrDmsF11cT3ffcBkUqsTKg7cCiEv+zjYH4F70f+/ZXSJg
	 a5eUyrQnBFQV9AiWFDYKPgO48RBpweqDrhlVgcPQe7XC57gL4IDHVgSbpXI8frdaOUpKi
	 qTCJuo7t63d+U0N9ZyUy3qZT7CvZrQo9j7iO2TI96HFUyrMM1MDTGg/Iid55jtWMg2azj
	 9dD1USSvvPRz6wKqw0R4fNGCe/q3cG1e9n8TwaAcZ8rPD3IcJpwPnEzpZrsMmxQwatw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HO8LwGM1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC6B606A32F;
	Thu,  3 Dec 2026 16:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HO8LwGM1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A4261F000C1;
	Thu,  3 Dec 2026 16:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796315490;
	bh=Q21eKboysDF5F9JcVo53AxVio/6DFmJMtB19+fFtyng=;
	h=From:To:Cc:Subject:Date;
	b=HO8LwGM1zYODStRvl+BdN7L+yoUc98MZLmAppYj5la7rVTl/MqaNxGEe70CUVsdyA
	 FjTos1Bn9oOILindnP+ZR066mGk1N5IL9vORwgJAdrGCLvDzUu1LYpOaaqCdB01iEA
	 NMkEVIZtv6r7rHJjRVc3uxd2Z4JgG4+kXkdwf95Ntb92bkpqkBe26+nja8GAJg6jTF
	 k6mk3zLE65TeNOhiKVjCPnLrG+c76rrAkqsdHrRjjA4l2qip3jdUP5zhBYIV70+7Jt
	 3xu0bN5sy5imR0P4lRI0OqWHh2ds0mRPOL6rTx0YBMYuHiu1xQ/TJ0PA2NyTZvX08v
	 NJVEtBy9phdhw==
From: Chris Mason <mason@kernel.org>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: akpm@linux-foundation.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	linux-kernel@vger.kernel.org,
	mason@kernel.org
Subject: [PATCH bpf 0/4] lib/buildid: fix a few bugs
Date: Thu,  3 Dec 2026 11:31:22 -0500
Message-ID: <20261203163126.48697-1-mason@kernel.org>
X-Mailer: git-send-email 2.55.0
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

Hi everyone,

These are AI generated fixes for a few buildid bugs.

Patches 1-3 add the checks that freader_fetch() needs before it calls
__kernel_read().  Without them, we can trigger a warning, overflow the
kernfs read buffer, or read from a socket.

Patch 4 limits the number of ELF notes we'll walk, so a bad file can't
lock up the CPU.

This is on top of v7.4-rc5.

Chris Mason (4):
  lib/buildid: check FMODE_READ before __kernel_read()
  lib/buildid: check the offset before __kernel_read()
  lib/buildid: check the file type before __kernel_read()
  lib/buildid: limit the number of ELF notes per parse

 lib/buildid.c | 37 +++++++++++++++++++++++++++++++------
 1 file changed, 31 insertions(+), 6 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.55.0

