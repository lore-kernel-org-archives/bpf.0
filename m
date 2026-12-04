Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357261;
	b=luWdQPHVQ2bWynxtZtyeW/zvO1VP+ZvbflEL2XiOII+GKbuGYFhM866+srYpwP8bAvp0
	 TkgS3ZG3aW+pQ+BpMobyc1sQsMjnz1/VcGB+WIS8oWPUHavD18YUw29Ke221c+r3/ZjGc
	 cLi7JF1y+KBw8Z6E/Otr0xY+WC4c5jB2YThBa4FYbbgCxMvzUcK6ViW9qVc6THjQAZ+84
	 r9jz8rTgkKg/VHx0WCFlg8HRB6kIIo1STn3y329actCNID+VtOxyJSeu1m2665NnDQDDS
	 tK2RwNLdwNz+dZpBOqpbaLa1xt3+mXyvHaUXZzrV2gv9nhXZUR72fji6saPojcX7Ryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=qMnA1J8cIwI+xstOnwLwxdlfuzTcunr7CqPSs7Gjosg=;
	b=SmCduy+b65QSjcMFHxjAByQ//o81wmnN3OiMo7L9caFkYjdWWGjVNEriMwq99QaVwOO/
	 kRU+tqJ+wkZV04q5/R3VQjS8iTBgRqYVQSp7tynMooa9H7Ynspub7jmx/BOXZXplx6+TA
	 1NqjnXF+/SiylFEnRChQ30abBHrxRWOZGP2LMiTYE71E/Bp5w92+/NQCTQX3f0BoEfNRv
	 p9ePCHjgMK0bwFnkxD0r26pwh+LNkGLi6cgsdSXYbfKb2eGhAYNdhtGJc33+8Fbt6Ebyq
	 HaxcUWjyR7t78/sYBBNTvSlpJwgqXvadGtFqog8yXnfrSCfmalQfvNJJjuvu/Bk85dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXEpLUm2;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB738606A32D
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 04:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB738606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXEpLUm2
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so243474b3a.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 20:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796357260; x=1796962060; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qMnA1J8cIwI+xstOnwLwxdlfuzTcunr7CqPSs7Gjosg=;
        b=yXEpLUm211fnJMpnCgjASWbCEVEYhWZyJj8mEhrs7RqeXpu6bpTTJDCZt1IuSM6UYw
         jleLAcBj6LNBi6ljZ3NtvRj9fP8z8DJd/QpcKPnbOywxtslK50n7HYL4bueFclMP5NkM
         z+N32OEmDtnsSdEeyTMredSdNMZOqSbhFzj3bIi12fAKPBlYY7R1+jV08wIZY0p4IKJD
         4hOAUax2NdpiqcFkAgRDynDx5HhYkeRbzJpnvwVKulUr7MyDoVWwFKHlSek+gQFTFrIq
         4mIj6z1IpyfF7aciCdRBuacpH6gY2XkkM8t/lP3v+27JF77aM9k6rl0ZN/LJiHigzgyP
         jX+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357260; x=1796962060;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qMnA1J8cIwI+xstOnwLwxdlfuzTcunr7CqPSs7Gjosg=;
        b=0PnUOY2usK0B4oFoPFmUgKdQx0xZrH7A1RT3DCBZBYAtmhQpylXYKzhMjFZDiuyc2k
         5deF4dTMD9TRR0yQiaz7rK0++zf8xg0y1567OTHvrkOxTx9Qfsw4FNu4boxPydc0lgG7
         g8Xnsjq1yh13GeXdThr7WspENuRwRKfD8SUQjPvdZA6cAKNCB3ENdoNAqlQ1dnHiwlGr
         MzGf9csi1ZioVQTtseCbbaVdxR+nXfx6ZP2wXrvazfweUhLpcnj0/MzNCe97qTdBdY9I
         fmSnw4XA9ihd4wUYm+vpoo3jYM77DZXAAJKUKxcDKjjsNMMsPGEBzDbvx/qREpeQqted
         5Uag==
X-Forwarded-Encrypted: i=1; AL+hErG6qkDpBCHoKhe5xhetzysLM6MzxDir77z+9mByIUENyMmq/6VmSITUJ+bmMlKa1jkEL04=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sAE8F674EoyjlnGllbJzThyFrj3AhT/nUwSsxbgaxoSdTDyTU
	5BE5KNcff8z+vE2t+2TA7CUHELLLM9l0Lkhjz1XD52BM8qhdt8rySJXg
X-Gm-Gg: AZFdTZdlmM9teD9AYE466rWrFejD88Ys3RxfhMHszpz/MDSoEov2/ZhLMMwyDBtsy0u
	xGwWdAlxVw5kMxD0VQmRYXUSApc39Tf9pV3m9eHeL2W377I1HUSz4KXMHVhinuS3kyEZ2GwF7jf
	/K5eG7OGhDvL3XNa8ZXJCiZcvQnsCjWzwG7Zd8VtYFhlJoFS0w3HND4fZE4a23HsrtP5jME4+x0
	IrSQ1t8SahZzACVreJJQ+OQBp8vhwKip9JydGeR3xZDa9Dxl8z/LMR6IDTvtvFmQWz9RP2wydeC
	mjF8R1rm8A7J0Hu414UykwE1T/8ypKZTDjW6ocZobz2pMf8PYucy+F7YWhDKC289WRzOuXZkcN1
	8OwNgAQSu6yosDj95n6PbEz+id0IQLcNg68pd667DrtwudfjB5KGcovjYgiH/xszdVV1jwY65Ol
	rUwp8W8C2cxRkXeqb9rwol5a3+owm8IdkwvVQ6lIr/7C5XddUoG+WBwbgZEezIwHppyIccSJLok
	g+VJhnAkpXi9ObWybN8lIWS2+pXvG4lioYvenzVdvjERDKS5hu5dbmzaQmixOjpcl64/MeP2ccY
	FnBAeV9jQ+TpD5XNZaRYVYUqzDT1cJJz2ipOZkH1mZyGDjSr0XlUmtrto41PK1KA3PRsRS40PHE
	R9kXTM98xphafbpbg0QVTQ4KcrrNELsywKA==
X-Received: by 2002:a17:90b:580f:b0:3b1:3e7a:6d8e with SMTP id 98e67ed59e1d1-3b5e06241afmr623534a91.10.1796357259762;
        Thu, 03 Dec 2026 20:07:39 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de13b6c3sm712339a91.0.2026.12.03.20.07.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:07:39 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 04:07:38 +0000
Message-Id: <DNBNI47GL7FY.2DWVKH64AY4SL@gmail.com>
Cc: <linux-kselftest@vger.kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>,
 =?utf-8?q?Daniel_M=C3=BCller?= <deso@posteo.net>
Subject: Re: [PATCH bpf] libbpf: Ignore integer type names in CO-RE type
 matching
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Haowen Deng" <denghaowen59@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261202141620.366-1-denghaowen59@gmail.com>
References: <20261202141620.366-1-denghaowen59@gmail.com>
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

On Wed, Dec 02, 2026 at 06:16 AM Haowen Deng <denghaowen59@gmail.com> wrote:
> Skip the integer name comparison and use the existing size and
> signedness checks. Add a BPF selftest that checks differently named
> integer parameters and verifies that a change in size or signedness
> still prevents a match.

That's not enough for char.
The kernel uses -funsigned-char since
commit 3bc753c06dd0 ("kbuild: treat char as always unsigned").
char is signed in bpf progs.
So local_sgn is 1, targ_sgn is 0 and this line returns 0:

	return local_t->size == targ_t->size && local_sgn == targ_sgn;

  prog type       vmlinux type        today  patch
  --------------  ------------------  -----  -----
  unsigned short  short unsigned int  0      1
  char            char                0      0
  bool            char                0      1

'char comm[16]' and 'const char *' args still don't match.
Same for trace_event_raw_* from vmlinux.h. They end with 'char __data[]'.
Same name and size is the same C type. Lets ignore the sign in that case.

> +static void test_integer_type_names(void)
> +{

No need for 47 lines that call libbpf internals.
With the fix the existing cases check the size and the sign.
a_struct___diff_sz is int vs long. int_typedef___diff is int vs unsigned.
Two lines in the existing progs cover the rest.
With these two lines I expect this from reading the code:

  subtest            today  patch  patch + diff
  -----------------  -----  -----  ------------
  type_based___diff  FAIL   OK     OK
  kernel             FAIL   FAIL   OK

The diff is on top of your patch. relo_core.c and both progs compile.

diff --git a/Documentation/bpf/llvm_reloc.rst b/Documentation/bpf/llvm_reloc.rst
index 44188e2..c420980 100644
--- a/Documentation/bpf/llvm_reloc.rst
+++ b/Documentation/bpf/llvm_reloc.rst
@@ -323,7 +323,8 @@ Notes:
 * The ``BPF_CORE_TYPE_MATCHES`` queries matching relation, defined as
   follows:
 
-  * for integers: types match if size and signedness match;
+  * for integers: types match if size and signedness match, ``char`` matches
+    ``char`` of any signedness;
   * for arrays & pointers: target types are recursively matched;
   * for structs & unions:
 
diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
index 9d81688..9c287cd 100644
--- a/tools/lib/bpf/relo_core.c
+++ b/tools/lib/bpf/relo_core.c
@@ -1548,6 +1548,7 @@ static int bpf_core_composites_match(const struct btf *local_btf, const struct b
  * Then, depending on type:
  * - integers:
  *   - match if size and signedness match
+ *   - char matches char of any signedness
  * - arrays & pointers:
  *   - target types are recursively matched
  * - structs & unions:
@@ -1654,7 +1655,13 @@ recur:
 		local_sgn = btf_int_encoding(local_t) & BTF_INT_SIGNED;
 		targ_sgn = btf_int_encoding(targ_t) & BTF_INT_SIGNED;
 
-		return local_t->size == targ_t->size && local_sgn == targ_sgn;
+		if (local_t->size != targ_t->size)
+			return 0;
+
+		/* signedness of plain char depends on compiler flags */
+		return local_sgn == targ_sgn ||
+		       bpf_core_names_match(local_btf, local_t->name_off,
+					    targ_btf, targ_t->name_off);
 	}
 	case BTF_KIND_PTR:
 		if (local_k != targ_k)
diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc.c b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
index a6690a3..80432c4 100644
--- a/tools/testing/selftests/bpf/prog_tests/core_reloc.c
+++ b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
@@ -7,7 +7,6 @@
 #include <sys/mman.h>
 #include <sys/syscall.h>
 #include <bpf/btf.h>
-#include "bpf/relo_core.h"
 #include "bpftool_helpers.h"
 
 static int duration = 0;
@@ -1148,54 +1147,8 @@ cleanup:
 	}
 }
 
-static void test_integer_type_names(void)
-{
-	static const struct {
-		const char *label;
-		int size;
-		int encoding;
-		int expected;
-	} cases[] = {
-		{ "same_size_and_signedness", 2, 0, 1 },
-		{ "different_size", 4, 0, 0 },
-		{ "different_signedness", 2, BTF_INT_SIGNED, 0 },
-	};
-	int i, local_int, local_proto, targ_int, targ_proto;
-	struct btf *btf;
-
-	btf = btf__new_empty();
-	if (!ASSERT_OK_PTR(btf, "btf_new"))
-		return;
-
-	local_int = btf__add_int(btf, "unsigned short", 2, 0);
-	if (!ASSERT_GT(local_int, 0, "local_int"))
-		goto out;
-	local_proto = btf__add_func_proto(btf, 0);
-	if (!ASSERT_GT(local_proto, 0, "local_proto") ||
-	    !ASSERT_OK(btf__add_func_param(btf, "mode", local_int), "local_param"))
-		goto out;
-
-	for (i = 0; i < ARRAY_SIZE(cases); i++) {
-		targ_int = btf__add_int(btf, "short unsigned int", cases[i].size,
-					cases[i].encoding);
-		if (!ASSERT_GT(targ_int, 0, "targ_int"))
-			goto out;
-		targ_proto = btf__add_func_proto(btf, 0);
-		if (!ASSERT_GT(targ_proto, 0, "targ_proto") ||
-		    !ASSERT_OK(btf__add_func_param(btf, "mode", targ_int), "targ_param"))
-			goto out;
-
-		ASSERT_EQ(bpf_core_types_match(btf, local_proto, btf, targ_proto),
-			  cases[i].expected, cases[i].label);
-	}
-out:
-	btf__free(btf);
-}
-
 void test_core_reloc(void)
 {
-	if (test__start_subtest("integer_type_names"))
-		test_integer_type_names();
 	run_core_reloc_tests(false);
 }
 
diff --git a/tools/testing/selftests/bpf/progs/core_reloc_types.h b/tools/testing/selftests/bpf/progs/core_reloc_types.h
index 5760ae0..db768b9 100644
--- a/tools/testing/selftests/bpf/progs/core_reloc_types.h
+++ b/tools/testing/selftests/bpf/progs/core_reloc_types.h
@@ -990,7 +990,7 @@ struct a_complex_struct___diff {
 		struct a_struct___forward *a;
 		void *b;
 	} x;
-	volatile long y;
+	volatile long long y;
 };
 
 union a_union___diff {
diff --git a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
index ee4a601..31e6f4b 100644
--- a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
+++ b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
@@ -37,6 +37,7 @@ struct mm_struct___wrong {
 
 struct task_struct___local {
     int pid;
+    char comm[16];
     struct mm_struct___wrong *mm;
 };
 

Also say in the commit log that bool now matches u8
and long matches long long.
Pls split libbpf and selftests changes and target bpf-next.

pw-bot: cr
