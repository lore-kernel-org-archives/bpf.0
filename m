Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006581;
	b=f3mAwS/MW834RwUZMS0qBMBnhR7NHI3gexpChw+yzbE31QirzZG0gugP3EC3q7rLaUDx
	 DKvewSVku3uCQYWcLNTw189euqLEcGNOBC59unF7JXgqYx3tU7ICKg2JEptetmd9LX4lb
	 JEkbwWkhh4np4YKAe1VS/YyrSd6vnwohPCD4j0km43gF3437IdhGCr8O7G+nFLh7pX95t
	 IGFYg1qQAuq/EEcINjceGi9oWGnJTStq9RDsrGCy5CDRz1Z5qh6oGZtUx+qP584QwuES0
	 fTaOhXvMS7xN2snsGYXV68ZWXe/uyV3ZQJ4v2Uk2E3Cm6YwBtLou9/uZuIiAFpJSjhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006581;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ibui8QvzSymp+pNKz/qvfIWitLC4PnDkdwWO6Dze0+s=;
	b=s0JJxt8uCUnh1KQPIyIDTIqGwFbp0BDoVuNemqfJ32ADR4YJTCHHSCQXsnw+Z/0B34+t
	 N3lYKxNz36a8SUnS8Dx0IL8liouG5DCtc6ntFGJJojjQayOGArf9bC80D/KENEvZZPcE+
	 HTCp2dxTR3KbRjagCBcsYM7gqQY32w7+h36a80csgCKbeEL+pWnX8I8WyiDSBoovy0pQ8
	 wHeUdUiBzYImpC+S1OC2h0tsZw02zlK8M9QlJZl2LPgceychc88HmhCN3N8Zd+H3ofuCe
	 59ZlwI6EODq2iR9NNgE66deXiThOk7TqEb7+i+C3JVMUk8lMNjaRhbXmeOCCFqXetFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ED0YXu8R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6836606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ED0YXu8R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90B921F01566;
	Fri, 11 Dec 2026 16:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006581;
	bh=ibui8QvzSymp+pNKz/qvfIWitLC4PnDkdwWO6Dze0+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ED0YXu8Rp2QLmHKf5/kqpPLpqdFPxf3rIkNgM6yDhUNEPCEkCMfp/Q8z/UziNqYSz
	 kCRj6B1Q+10UrxDWHKwvyLZNGeSLdduYhMOITiOx6AccV81qb2DSLK0WKye2bR+4RT
	 BLbfjYMgfnTkY+kUDFGMb5ac1XftjI+k+h18NgBlxA+tIIrl6N1RUitE4kjBWlEYCv
	 P5SqyjjZuBJKXQo2aO02fmjgJjyzJvsWyQDRBVPnkYgEaMN1J9D/msMOzC0TKJIjDZ
	 pmgsujhH8HUgXVQFAWLcNTZYbhha3PLCI3ne3bb08xTZc/KKx4kNV+GZQjkScBFwXf
	 biZvkIooVBYkQ==
Message-ID: <sashiko-outbox-263958@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/2] selftests/bpf: test bpf_file_readahead()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210-b4-bpf-file-readahead-v1-2-16e5cdd35dfd@bacik.io>
References: <20261210-b4-bpf-file-readahead-v1-0-16e5cdd35dfd@bacik.io>
 <20261210-b4-bpf-file-readahead-v1-2-16e5cdd35dfd@bacik.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:29:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: double unlink of temp file path in
  readahead_test_file()
--

commit 934fc41147a62a3774802bfd2348a663b0d9db8d
Author: Josef Bacik <josef@bacik.io>

selftests/bpf: test bpf_file_readahead()

This commit adds selftests for bpf_file_readahead(), including a test
that drops a file from the page cache and triggers readahead until the
BPF program can read it, along with negative tests for invalid arguments
and non-sleepable contexts.

> diff --git a/tools/testing/selftests/bpf/prog_tests/file_reader.c b/tools=
/testing/selftests/bpf/prog_tests/file_reader.c
> index e59c6c87e9d56..ee22694bccb94 100644
> --- a/tools/testing/selftests/bpf/prog_tests/file_reader.c
> +++ b/tools/testing/selftests/bpf/prog_tests/file_reader.c

[ ... ]

> +static int readahead_test_file(const char *dir, void **whole, const char=
 **why)
> +{
> +	struct statfs sfs;
> +	char path[64];
> +	void *map;
> +	int fd, i;
> +
> +	*whole =3D MAP_FAILED;
> +	snprintf(path, sizeof(path), "%s/file_reader_readahead_XXXXXX", dir);
> +	fd =3D mkstemp(path);
> +	if (fd < 0) {
> +		*why =3D "can't make a file";
> +		return -1;
> +	}
> +	*why =3D "can't write the file";
> +	if (write(fd, file_contents, sizeof(file_contents)) !=3D sizeof(file_co=
ntents) ||
> +	    fsync(fd) || fstatfs(fd, &sfs))
> +		goto unsuitable;
> +	unlink(path);
> +	/* the program is given an overlayfs file, whose own mapping never hold=
s a page */
> +	*why =3D "overlayfs stores a file's pages in the underlying file";
> +	if (sfs.f_type =3D=3D OVERLAYFS_SUPER_MAGIC)
> +		goto unsuitable;

[ ... ]

> +unsuitable:
> +	unlink(path);
> +	if (*whole !=3D MAP_FAILED)
> +		munmap(*whole, sizeof(file_contents));
> +	*whole =3D MAP_FAILED;
> +	close(fd);
> +	return -1;
> +}

[Severity: Low]
Can the unsuitable label call unlink(path) a second time after path was
already unlinked?

Every suitability check after the first unlink(path) jumps to unsuitable
and unlinks path again.  When dir is /tmp, another process could reuse
that name in the meantime (for instance during the POSIX_FADV_WILLNEED
wait loop) and have its file deleted since test_progs runs as root.

Unlinking path right after mkstemp() succeeds and dropping unlink(path)
from the unsuitable label would avoid the double unlink.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-bpf-fil=
e-readahead-v1-0-16e5cdd35dfd@bacik.io?part=3D2
