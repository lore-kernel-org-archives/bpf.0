Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520004;
	b=lX7RsDItemfo6q5pUTRlu53OnNqj3iOLhl1foN5Tl2gFklT9FLP2br3WpV02ZBbMUepy
	 yBSp3Ec7Cxk0lknH7tRcAiBhpU1in7f6ld9ZiJuni6+MHVyEKDRm6xKbT1pc9H+833325
	 +brMjhd7FNriUROootl8IT9dzzrcgsOxBOGVkX++Yb+I+7d8bezA7btrniwPkXVrY3IDx
	 rqLCfhatIwzIphE9IPwJwYMdZYFxiJyZKIzHmqp3qvfT7SThUs5cyIQKsVy+BMWO8bXBP
	 +YvCr86S7+llFXOW+Am1fNyKW+jr9rEapaKaIT4E721o8fvKjw9jvC61Gwan5he9miA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520004;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Yb+Q+JnNg34GQay1zmWSqoMYulWSkVH4aY7JlCpZWrw=;
	b=V7oWjp8Nqy0e/h8uuGYFCt8uBmPUsxN9UtU7ecmagyJlqKCJLR9UTDlvkVlSoetgkW0L
	 vM7vKE0ZVZkRb2vCenvDKdeAdjSly9f/vkhdXgwa4NmtYQso2CD2Dybc1rvti0j6pbrcL
	 v+aw2A1DuWnUhW1+SHeelJvAxsuo/m8/DkTotEDOKosNpxTf25TmW83pvxVTxJv/KelRQ
	 0ylcXGNZT37ji9QR8s3I2wsfw0ggDxlPwUqqMEUuMzvIc2V1NDJQMbU14Vt4nGVNh+bDH
	 h8EBIHnWpZE8sBQnRJcZHuBH8oCh3nocg1WYTcqrA6uOhSUVZnQ0+tQKKxVe/hSXJbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tse34UDO;
	arc=none smtp.remote-ip=91.218.175.141
Received: from out-141.mta0.migadu.com (out-141.mta0.migadu.com [91.218.175.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348DC606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 04:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 348DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tse34UDO
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kfWj0oHiYolC7bwmZYVpCt5NBj/XHXAOKKZzLFNdEyc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798520000; v=1; x=1799124800;
 b=Tse34UDOlBKAknbkwChWY3TcZosE6K1tybxumnPWcdZxDzQmgAMMSuty0v+O7PMJWE4bn2nw
 +KaSNnX8f9gaBt6mWHVn3fon/NyiVQuachRZOAvwBHxl1k80jXJ1XZMn6MtSP7+8ewlUp1c/6Vv
 PJt+6BDgR/pLCKv3StyaFxa4=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a0fdcb6e2dd2cbd5;
	Tue, 29 Dec 2026 04:53:19 +0000
X-Mizu-Trace-ID: a0fdcb6e2dd2cbd5
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf-next] selftests/bpf: Link sign-file with CRYPTO_LIBS
Date: Mon, 28 Dec 2026 20:53:08 -0800
Message-ID: <20261229045308.682819-1-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.98.0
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

In BPF CI, sign-file is built on the host and runs in the test VM.
If the two ship different libcrypto sonames, sign-file fails to start.
This happened [1] when the BPF CI build image moved to OpenSSL 4 and
the VM rootfs stayed at OpenSSL 3, and signed_loader and
verify_pkcs7_sig failed:

  ./sign-file: error while loading shared libraries: libcrypto.so.4: cannot open shared object file: No such file or directory

bpftool also runs in the VM. It takes its libcrypto link flags from
CRYPTO_LIBS (which can also be given on the make command line), while
the sign-file rule always links the output of pkg-config --libs
libcrypto. Make the two consistent: the sign-file rule also links
$(CRYPTO_LIBS), with the pkg-config output as its default.

This allows CRYPTO_LIBS=-l:libcrypto.a to link the static library into
both binaries, so the VM no longer needs the libcrypto of the build
host.

[1] https://github.com/kernel-patches/vmtest/issues/563

Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 tools/testing/selftests/bpf/Makefile           | 3 +--
 tools/testing/selftests/bpf/Makefile.buildvars | 2 ++
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/bpf/Makefile b/tools/testing/selftests/bpf/Makefile
index ef6736d930e3..7f457046f856 100644
--- a/tools/testing/selftests/bpf/Makefile
+++ b/tools/testing/selftests/bpf/Makefile
@@ -204,8 +204,7 @@ $(OUTPUT)/sign-file: ../../../../scripts/sign-file.c
 	$(call msg,SIGN-FILE,,$@)
 	$(Q)$(CC) $(shell $(PKG_CONFIG) --cflags libcrypto 2> /dev/null) \
 		  -I$(srctree)/tools/include/uapi/ \
-		  $< -o $@ \
-		  $(shell $(PKG_CONFIG) --libs libcrypto 2> /dev/null || echo -lcrypto)
+		  $< -o $@ $(CRYPTO_LIBS)
 
 # This should really be a grouped target, but make versions before 4.3 don't
 # support that for regular rules. However, pattern matching rules are implicitly
diff --git a/tools/testing/selftests/bpf/Makefile.buildvars b/tools/testing/selftests/bpf/Makefile.buildvars
index c5f4aee5a3b9..fb3aca1ba45e 100644
--- a/tools/testing/selftests/bpf/Makefile.buildvars
+++ b/tools/testing/selftests/bpf/Makefile.buildvars
@@ -35,6 +35,8 @@ OPT_FLAGS	?= $(if $(RELEASE),-O2,-O0)
 
 LIBELF_CFLAGS	:= $(shell $(PKG_CONFIG) libelf --cflags 2>/dev/null)
 LIBELF_LIBS	:= $(shell $(PKG_CONFIG) libelf --libs 2>/dev/null || echo -lelf)
+# Also read by the bpftool sub-make when given on the command line.
+CRYPTO_LIBS	?= $(shell $(PKG_CONFIG) --libs libcrypto 2>/dev/null || echo -lcrypto)
 
 # When BPF_STRICT_BUILD is 1, any BPF object, skeleton, test object, or
 # benchmark compilation failure is fatal. Set to 0 to tolerate failures
-- 
2.53.1-Meta

