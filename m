Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548109;
	b=1+4lnts9DmgiTsZpYujvWkj5qCA+nK05SgD98mCQiJRwqqKEJwYMBGgkoCi/jytS+eCH
	 2DSmAwckb3gbEMrecwz2gWOLEjygPY0MlaEuBpbdkSfxBWMsvfelYAwUfjwOwvEmAuelZ
	 IUXApJ3NDMNNzj9tFLsSTfr2O4N8a+YBJ70vdtRu/6B3HwXDHPLrBSgWM+NlTOYB8BTKC
	 H31ISpmT6rzmJkr+vpSvW11HmnCd/eaueGOTupdbzta6CbOnTVRIeA5tz5+OqssYeeEBl
	 V+C42cEq52RAphud8BZEsKVf0CmLX4maRrBN6dQSoxK3HXklSf3Lw7yx5uaEmCHccUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548109;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=2y7W2feiYcNkNZp1hTDiSfJJ9+Nh2KykPcGlBaIOsB0=;
	b=DcY1RmcoqIlhuabskUSWqtzcQbXF/zn276nLL6gB/TOpm0KM4Ye11JVSLDZPHwlFbKGg
	 tdUtAUSfv3WDVU0hhx6ALJ50kNbMAsXG0ixKDvIzXK7I9IQeydg9ec8ojD6hDBSRCKx4l
	 do+tDgAP6HIkTJXJHNlJ2+KUWBTym3NfEtDY/A/ffpgB4HZ03WbqghvDMOpcuYmBZqVAx
	 fZb+eRB8lg3GNKodxK9Cc2kVX7ZPCo1dhoH5Pi68cecSyjY/W7nWJixtl8C/DDAhGy5E5
	 tnlYYDnu4+4RXLLEWxySg15BZEtNBsX8SzTenqJH/hk3v9T1PwEGoSxE1CGbShNfSEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AxLThIY9;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1A6606A31F
	for <vhost-user@lists.linux.dev>; Tue, 29 Dec 2026 12:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AxLThIY9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798548106;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2y7W2feiYcNkNZp1hTDiSfJJ9+Nh2KykPcGlBaIOsB0=;
	b=AxLThIY9nOMq7sISUDTqXU9eaeM546oN7X2dZxoku1KTfVyGt7vzMZe+9SCSH2CZ8N2e44
	RPFZ1VOL9kxMWdly1/IvBYi+KKUY9Ikj0/D9Bu1xDQ9+Luwzu03KtG8JEcywAEjmPZf8aG
	9oH91zKbGehx4p1i5UuRFO5gfWMKU7s=
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-197-LmwCD_-5OvGaCZoecF90gg-1; Tue, 29 Dec 2026 12:41:44 +0000
X-MC-Unique: LmwCD_-5OvGaCZoecF90gg-1
X-Mimecast-MFC-AGG-ID: LmwCD_-5OvGaCZoecF90gg_1798548104
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbfd324fd9so4281776a91.1
        for <vhost-user@lists.linux.dev>; Tue, 29 Dec 2026 04:41:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548104; x=1799152904;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2y7W2feiYcNkNZp1hTDiSfJJ9+Nh2KykPcGlBaIOsB0=;
        b=18QtovYrdU+QGnePAnXyIzJ7J2khG8migjC0oMfPI2Oc8WXn6f2UyGqQFWFbiE9Kp9
         d7VutiGxiXTBbwhg03VN1GKYvYIO/8GQb/zfktI4+ylSHMzCAXck+7UOVJiGvHAElVIK
         quE+7mNVQAG1ddNlrHekh/9oj1+E2/kkSorfsNBmxwMuXHcgMGMgihnC73l8qDk7bqa1
         uT6A+AWqEXNZpdOlrnBmBgeNVdz9Gy0eBP4NvgKUfJuioW4wyR7BxO55IPtgYkjhGCMX
         6jXterAts/1KbUrebru9L91YvB6lb3tOB3lJ7VynwHrjBVtygth+G+elswuCSe3kmHDL
         9X+A==
X-Forwarded-Encrypted: i=1; AL+hErHrTt+fiO80id0HvLdP5UMMd7rxRYnqiOBchKvrSCshoXOcuor3Vp2dcnBFJMGl7FDKluSCp2u5iit0@lists.linux.dev
X-Gm-Message-State: AB4q+uFlrbmWP6iLRa1H1eEk31Y0F9Wb6wOdqtsDkgZXagEIneia6ENz
	J6RA5hHoq1fTHZv9aVoz0THgWMD0EAdywW3Qy3NpzBVttLeOAtUNrZm+k8yOlW6C6nHZc9U+wgE
	UZvYnZEVunxsnWpV9cs+DJ0rEZK2f3usHikrSEYzV1DgWLID5h6rwNmn16eDvmp/P891DWg4FHs
	GBsp5570Gsy1St08vIdk8xd//BTrDfQkLpOW60pA==
X-Gm-Gg: AZFdTZeVLbSINLIu32j+8XwWvQjXX3hBj4Ldojg++J3yxrFy6Q9M7TB+oL2yJ7czcJH
	OPMBLA07oJVAsUkooEvV0yc5cvkcfeoU6FQHIYYtfo7SSOQnlly8yi3+voU/uXSTji8gWkjv1xB
	z4ezVCCukasPBWxFBcwxMG+5rqn9cIAI93y0Hi8yWCGwCXnflESkrSTobsHqr81rua0ClZt3Kgr
	pfWH66p0f0hiGBhYh8m2VlaORqzxXmELpTSqMyym/xk48iSpqeq+oZSSfGHFmrgSt792yAoe/k/
	Ib0Q3txlDCcj
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr19410054a91.61.1798548103572;
        Tue, 29 Dec 2026 04:41:43 -0800 (PST)
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id
 98e67ed59e1d1-3bbbb7b6fe1mr19410034a91.61.1798548103080; Tue, 29 Dec 2026
 04:41:43 -0800 (PST)
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-12-a95201970bb0@redhat.com> <12a12bc4-7b5f-4d8d-b0a2-5d0019562de5@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <12a12bc4-7b5f-4d8d-b0a2-5d0019562de5@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 29 Dec 2026 16:41:31 +0400
X-Gm-Features: Aa3M54qkIK3PaE79RsOP33R6ENQel1nf5H0p_aJrDLOgi_uQh1PP2KO8a4c7Pvg
Message-ID: <CAMxuvaz3twoMPqSdRsXZPX5Vy7tzPhFPeH5wQd_4FGJ0xLDBXQ@mail.gmail.com>
Subject: Re: [PATCH v8 12/22] docs/interop/vhost-user-gpu: document replies
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Cc: qemu-devel@nongnu.org, Dmitry R <rdmitry@taktcycles.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>, 
	Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, vhost-user@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Yec7CHYlw4npeQ1rKN9kjmd3JqOvo5F5v3bFDTLLmQc_1798548104
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

hi

On Mon, Dec 28, 2026 at 2:29=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/10 21:59, Marc-Andr=C3=A9 Lureau wrote:
> > The protocol does not say that a request with a reply payload must
> > always get a reply. QEMU did not reply to GET_EDID with an invalid
> > scanout id, and the back-end, waiting for it, stalled its control
> > queue.
> >
> > Require a reply to every such request, in request order, and report
> > errors in the reply payload, using the virtio-gpu response header type
> > where there is one.
>
> vhost_user_gpu_chr_read() omits replies for undersized GET_EDID and
> DMABUF_UPDATE messages, though that may be worth treating as a bug.
>

good catch, added "hw/display/vhost-user-gpu: reply to undersized
requests" patch in v9

> >
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
>
> Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
>
> Regards,
> Akihiko Odaki
>
> > ---
> >   docs/interop/vhost-user-gpu.rst | 13 +++++++++++++
> >   1 file changed, 13 insertions(+)
> >
> > diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-=
gpu.rst
> > index 0c9aafb1b46e..ef8d1c004e1e 100644
> > --- a/docs/interop/vhost-user-gpu.rst
> > +++ b/docs/interop/vhost-user-gpu.rst
> > @@ -205,6 +205,19 @@ requests sent before the stop may still arrive aft=
er it. The back-end
> >   must consume and discard them, so they are not taken for the replies =
to
> >   later requests.
> >
> > +Replies
> > +-------
> > +
> > +The front-end must reply to every request that has a reply payload,
> > +even when the request is invalid, since the back-end may wait for it.
> > +The reply has the same request type, the reply flag set, and the reply
> > +payload documented for the request. Replies are sent in the order of
> > +the requests.
> > +
> > +Errors are reported in the reply payload when it allows it. For a
> > +virtio-gpu response structure, the ``type`` field of its header is set
> > +to one of the ``VIRTIO_GPU_RESP_ERR_*`` values.
> > +
> >   Message types
> >   -------------
> >
> >
>
