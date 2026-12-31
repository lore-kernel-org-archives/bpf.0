Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732922;
	b=piW1nGLAIwO3hPtwFval2v3L1M87tlYrcaFSniwRR/8uD1lfDlebK6POG4aAiZ6W4kK4
	 P46u+oUuVoRFpezAVJ//xEm3engMpYVWXs7fua5gEIYbJCxzzQcLsEMRef7TxHcWZs7OJ
	 BsilCaM1rrVzw2vU3XYJhDNS0MZucCRs0QRahngLOCicnCkX6Z3GEPvAqXroZYZrFBTPy
	 0uGmLsrj7k/ST0awLhEWUiLz5spVVTQBXP5KC1emF9o36Lh4xPWAiAcicnqi2C+4Y2Qfc
	 BDlcHW+rM/w1RtP+s9nbxT1Ba2rJwR8xggPJCxRerTDntAURRmqF/l9PM7XLP17Im+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732922;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Zva9a5hg9M0qEehAesxjSGe4TQvtXMwJuaDQYhecLno=;
	b=yIhYmHQGIPI5R14CBtDJpuVbP6kPQzzesvSM1tY/S9kV+BqU/gprUGepjUQgZtJVNtKT
	 g/lj0s5w6Gv+YB4zlvLxkVSEeogmTvSsXR20BlrPltKO321+G395IYOsJUYS8+4qOx5ox
	 pWMIqrFaOYw2m1IWQndat2kYS1i2HsCTBC7EgtG33a1Dzz5GvdscU3T4EMxTQrVGYY7um
	 Ic2mbugMYLAA6LZS1m5+af1zYeG1FnafmH37GhpjCIIt294SukLZmzK0RGuNOgk3G/E8O
	 +QCK+xWXpYwmfcVfw3Y8EQ7evN5BxMFD25du0oy95q/qXRPwUXUVmNcD3ejFSVeBXpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=GSKrs5Oj;
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86EE606A31F;
	Thu, 31 Dec 2026 16:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=GSKrs5Oj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1798732919; x=1798992119;
	bh=Zva9a5hg9M0qEehAesxjSGe4TQvtXMwJuaDQYhecLno=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=GSKrs5OjcWlSlVXc6cjXQ0IK7ggwQwE6vBTVwTyCdrCbGpC4tYFsKgH/ic7+2UnWz
	 +1TIWoAj/+0CWoyxBFCqW+0M0zBtXF6YvyFwWp9+6s+gDnOlfz9rsVrDEE+IsvyRGT
	 OOCS5o2znZJa5WAV4YU/FhdS76DXDjB+vIoMbg86A8dSpNH9I48ECQVI/SUY1X7PER
	 WHaNLcAZkR90MhHSHir06wtiMt1OdaM5o/Kkyv12Hof0mZOg8z/DDWeRaruTlCbsWm
	 E8QbHhsRd7Vj2IadEH/ZXf8w+vZRmSbmyPq/oKXNonmO7szlAGzHgEltfRuQkqkxEs
	 //OSp6lWsX+eA==
Date: Thu, 31 Dec 2026 16:01:52 +0000
To: bpf@vger.kernel.org
From: Ananta Srikar Puranam <anantasrikar@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, shuah@kernel.org, linux-kselftest@vger.kernel.org, swarn.priya@wsu.edu, basavesh.shivakumar@wsu.edu, Ananta Srikar Puranam <anantasrikar@pm.me>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Check that the fixed up verifier log stays terminated
Message-ID: <20261231160020.264536-3-anantasrikar@pm.me>
In-Reply-To: <20261231160020.264536-1-anantasrikar@pm.me>
References: <20261231160020.264536-1-anantasrikar@pm.me>
Feedback-ID: 205594559:user:proton
X-Pm-Message-ID: 384a9f176af38a51febaf8396514a63897769daf
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

bad_core_relo() gives libbpf 240 or 300 bytes of a zeroed 8KB array,
so the string checks read past that size into zeroes and cannot notice
a missing terminating zero. Check that the log has a zero within the
size given to libbpf.

Claude (an AI assistant) helped me write this test change. I reviewed
it and checked that bad_core_relo_trunc_partial fails without the
previous patch and passes with it.

Signed-off-by: Ananta Srikar Puranam <anantasrikar@pm.me>
---
 tools/testing/selftests/bpf/prog_tests/log_fixup.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/log_fixup.c b/tools/tes=
ting/selftests/bpf/prog_tests/log_fixup.c
index 57c6751a0e..cf6d4ea101 100644
--- a/tools/testing/selftests/bpf/prog_tests/log_fixup.c
+++ b/tools/testing/selftests/bpf/prog_tests/log_fixup.c
@@ -30,6 +30,10 @@ static void bad_core_relo(size_t log_buf_size, enum trun=
c_type trunc_type)
 =09if (!ASSERT_ERR(err, "load_fail"))
 =09=09goto cleanup;
=20
+=09/* the rest of log_buf is zeroed, so check the terminator explicitly */
+=09if (!ASSERT_OK_PTR(memchr(log_buf, 0, log_buf_size ?: sizeof(log_buf)),=
 "log_buf_nul"))
+=09=09goto cleanup;
+
 =09ASSERT_HAS_SUBSTR(log_buf,
 =09=09=09  "0: <invalid CO-RE relocation>\n"
 =09=09=09  "failed to resolve CO-RE relocation <byte_sz> ",
--=20
2.98.0


